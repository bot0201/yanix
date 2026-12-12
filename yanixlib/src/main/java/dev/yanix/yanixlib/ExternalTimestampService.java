package dev.yanix.yanixlib;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.CompletionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import org.bukkit.Bukkit;
import org.bukkit.command.CommandSender;
import org.bukkit.plugin.java.JavaPlugin;

final class ExternalTimestampService {
    private static final Duration REQUEST_TIMEOUT = Duration.ofSeconds(8);

    private final JavaPlugin plugin;
    private final DatapackStorage storage;
    private final URI endpoint;
    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(REQUEST_TIMEOUT)
            .followRedirects(HttpClient.Redirect.NEVER)
            .build();
    private final ExecutorService ioExecutor;

    private boolean requestInProgress;

    ExternalTimestampService(JavaPlugin plugin, DatapackStorage storage, String endpoint) {
        this.plugin = plugin;
        this.storage = storage;
        this.endpoint = validateEndpoint(endpoint);
        this.ioExecutor = Executors.newSingleThreadExecutor(runnable -> {
            Thread thread = new Thread(runnable, "YanixLib-IO");
            thread.setDaemon(true);
            return thread;
        });
    }

    void fetch(String requestId, CommandSender sender) {
        if (requestInProgress) {
            storage.writeError(requestId, "A timestamp request is already in progress");
            sender.sendMessage("YanixLib: a timestamp request is already in progress.");
            return;
        }
        storage.writeResponse(requestId, "status:\"pending\"");
        requestInProgress = true;

        CompletableFuture.supplyAsync(this::requestTimestamp, ioExecutor)
                .whenComplete((timestamp, error) -> {
                    if (!plugin.isEnabled()) {
                        return;
                    }
                    Bukkit.getScheduler().runTask(plugin, () -> {
                        try {
                            if (error == null) {
                                storage.writeResponse(requestId, "status:\"ok\",epoch_seconds:" + timestamp
                                        + ",epoch_millis:" + (timestamp * 1000L));
                            } else {
                                Throwable cause = error instanceof CompletionException && error.getCause() != null
                                        ? error.getCause() : error;
                                storage.writeError(requestId, cause.getMessage());
                                plugin.getLogger().warning("External timestamp request failed: "
                                        + cause.getMessage());
                            }
                        } catch (IllegalStateException exception) {
                            plugin.getLogger().severe("Could not write timestamp response: " + exception.getMessage());
                        } finally {
                            requestInProgress = false;
                        }
                    });
                });
        sender.sendMessage("YanixLib: timestamp request accepted (" + requestId + ").");
    }

    void close() {
        ioExecutor.shutdownNow();
    }

    private long requestTimestamp() {
        HttpRequest request = HttpRequest.newBuilder(endpoint)
                .timeout(REQUEST_TIMEOUT)
                .header("User-Agent", "YanixLib/1.0")
                .GET()
                .build();
        try {
            HttpResponse<InputStream> response = httpClient.send(request, HttpResponse.BodyHandlers.ofInputStream());
            try (InputStream ignored = response.body()) {
                if (response.statusCode() < 200 || response.statusCode() >= 400) {
                    throw new IOException("Timestamp endpoint returned HTTP " + response.statusCode());
                }
                String date = response.headers().firstValue("Date")
                        .orElseThrow(() -> new IOException("Timestamp endpoint has no Date header"));
                return ZonedDateTime.parse(date, DateTimeFormatter.RFC_1123_DATE_TIME).toEpochSecond();
            }
        } catch (IOException exception) {
            throw new CompletionException(exception);
        } catch (InterruptedException exception) {
            Thread.currentThread().interrupt();
            throw new CompletionException(exception);
        }
    }

    private static URI validateEndpoint(String value) {
        URI endpoint = URI.create(value);
        if (!"https".equalsIgnoreCase(endpoint.getScheme()) || endpoint.getHost() == null
                || endpoint.getUserInfo() != null) {
            throw new IllegalArgumentException("time-endpoint must be an HTTPS URL without user information");
        }
        return endpoint;
    }
}
