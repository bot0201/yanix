package dev.yanix.yanixlib;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.time.Duration;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.CompletionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import org.bukkit.Bukkit;
import org.bukkit.command.Command;
import org.bukkit.command.CommandExecutor;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.plugin.messaging.PluginMessageListener;

public final class YanixLibPlugin extends JavaPlugin implements CommandExecutor, PluginMessageListener, Listener {
    private static final String CHANNEL = "yanixlib:packet";
    private static final String STORAGE = "yanixlib:api";
    private static final int MAX_TEXT_BYTES = 12 * 1024;
    private static final int MAX_QUEUED_PACKETS = 32;
    private static final Duration REQUEST_TIMEOUT = Duration.ofSeconds(8);

    private final Map<UUID, ArrayDeque<String>> incomingPackets = new HashMap<>();
    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(REQUEST_TIMEOUT)
            .followRedirects(HttpClient.Redirect.NEVER)
            .build();

    private ExecutorService ioExecutor;
    private URI timeEndpoint;
    private boolean timestampRequestInProgress;

    @Override
    public void onEnable() {
        saveDefaultConfig();
        timeEndpoint = validateTimeEndpoint(getConfig().getString("time-endpoint",
                "https://www.google.com/generate_204"));
        ioExecutor = Executors.newSingleThreadExecutor(runnable -> {
            Thread thread = new Thread(runnable, "YanixLib-IO");
            thread.setDaemon(true);
            return thread;
        });

        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(),
                "execute unless data storage " + STORAGE + " responses run data modify storage "
                        + STORAGE + " responses set value {}")) {
            throw new IllegalStateException("Could not initialize YanixLib datapack storage");
        }

        Objects.requireNonNull(getCommand("yanixlib"), "Missing /yanixlib command").setExecutor(this);
        getServer().getPluginManager().registerEvents(this, this);
        getServer().getMessenger().registerOutgoingPluginChannel(this, CHANNEL);
        getServer().getMessenger().registerIncomingPluginChannel(this, CHANNEL, this);
        getLogger().info("YanixLib enabled; datapack API storage is " + STORAGE);
    }

    @Override
    public void onDisable() {
        getServer().getMessenger().unregisterIncomingPluginChannel(this, CHANNEL, this);
        getServer().getMessenger().unregisterOutgoingPluginChannel(this, CHANNEL);
        incomingPackets.clear();
        if (ioExecutor != null) {
            ioExecutor.shutdownNow();
        }
    }

    @EventHandler
    public void onPlayerQuit(PlayerQuitEvent event) {
        incomingPackets.remove(event.getPlayer().getUniqueId());
    }

    @Override
    public boolean onCommand(CommandSender sender, Command command, String label, String[] args) {
        if (!sender.hasPermission("yanixlib.use")) {
            sender.sendMessage("You do not have permission to use YanixLib.");
            return true;
        }

        if (args.length == 0) {
            sendUsage(sender);
            return true;
        }

        try {
            switch (args[0].toLowerCase()) {
                case "time" -> fetchTime(sender, args);
                case "packet" -> handlePacket(sender, args);
                case "file" -> handleFile(sender, args);
                case "clear" -> clearResponse(sender, args);
                default -> sendUsage(sender);
            }
        } catch (IllegalArgumentException | IOException exception) {
            sender.sendMessage("YanixLib: " + exception.getMessage());
            getLogger().warning("Command failed: " + exception.getMessage());
            writeCommandError(args, exception.getMessage());
        }
        return true;
    }

    @Override
    public void onPluginMessageReceived(String channel, Player player, byte[] message) {
        if (!CHANNEL.equals(channel)) {
            return;
        }
        if (message.length > MAX_TEXT_BYTES) {
            getLogger().warning("Rejected oversized packet from " + player.getName());
            return;
        }

        final String payload;
        try {
            payload = StandardCharsets.UTF_8.newDecoder()
                    .onMalformedInput(CodingErrorAction.REPORT)
                    .onUnmappableCharacter(CodingErrorAction.REPORT)
                    .decode(ByteBuffer.wrap(message))
                    .toString();
        } catch (CharacterCodingException exception) {
            getLogger().warning("Rejected non-UTF-8 packet from " + player.getName());
            return;
        }
        if (payload.indexOf('\0') >= 0) {
            getLogger().warning("Rejected packet containing NUL from " + player.getName());
            return;
        }

        ArrayDeque<String> queue = incomingPackets.computeIfAbsent(player.getUniqueId(), ignored -> new ArrayDeque<>());
        if (queue.size() >= MAX_QUEUED_PACKETS) {
            getLogger().warning("Rejected packet because " + player.getName() + "'s receive queue is full");
            return;
        }
        queue.addLast(payload);
    }

    private void fetchTime(CommandSender sender, String[] args) {
        requireLength(args, 2, "/yanixlib time <request-id>");
        String requestId = validateRequestId(args[1]);
        if (timestampRequestInProgress) {
            writeError(requestId, "A timestamp request is already in progress");
            sender.sendMessage("YanixLib: a timestamp request is already in progress.");
            return;
        }
        writeResponse(requestId, "status:\"pending\"");
        timestampRequestInProgress = true;

        CompletableFuture.supplyAsync(this::requestTimestamp, ioExecutor)
                .whenComplete((timestamp, error) -> {
                    if (!isEnabled()) {
                        return;
                    }
                    Bukkit.getScheduler().runTask(this, () -> {
                        try {
                            if (error == null) {
                                writeResponse(requestId, "status:\"ok\",epoch_seconds:" + timestamp
                                        + ",epoch_millis:" + (timestamp * 1000L));
                            } else {
                                Throwable cause = error instanceof CompletionException && error.getCause() != null
                                        ? error.getCause() : error;
                                writeError(requestId, cause.getMessage());
                                getLogger().warning("External timestamp request failed: " + cause.getMessage());
                            }
                        } catch (IllegalStateException exception) {
                            getLogger().severe("Could not write timestamp response: " + exception.getMessage());
                        } finally {
                            timestampRequestInProgress = false;
                        }
                    });
                });
        sender.sendMessage("YanixLib: timestamp request accepted (" + requestId + ").");
    }

    private long requestTimestamp() {
        HttpRequest request = HttpRequest.newBuilder(timeEndpoint)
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

    private void handlePacket(CommandSender sender, String[] args) throws IOException {
        if (args.length < 2) {
            throw new IllegalArgumentException("Usage: /yanixlib packet <send|receive> ...");
        }
        switch (args[1].toLowerCase()) {
            case "send" -> {
                if (args.length < 5) {
                    throw new IllegalArgumentException(
                            "Usage: /yanixlib packet send <player> <request-id> <payload>");
                }
                Player target = getServer().getPlayerExact(args[2]);
                if (target == null) {
                    throw new IllegalArgumentException("Player is not online: " + args[2]);
                }
                String requestId = validateRequestId(args[3]);
                String payload = joinArgs(args, 4);
                ensureTextSize(payload, "Packet");
                target.sendPluginMessage(this, CHANNEL, payload.getBytes(StandardCharsets.UTF_8));
                writeResponse(requestId, "status:\"ok\",bytes:" + payload.getBytes(StandardCharsets.UTF_8).length);
                sender.sendMessage("YanixLib: packet sent to " + target.getName() + ".");
            }
            case "receive" -> {
                requireLength(args, 4, "/yanixlib packet receive <player> <request-id>");
                Player player = getServer().getPlayerExact(args[2]);
                if (player == null) {
                    throw new IllegalArgumentException("Player is not online: " + args[2]);
                }
                String requestId = validateRequestId(args[3]);
                ArrayDeque<String> queue = incomingPackets.get(player.getUniqueId());
                if (queue == null || queue.isEmpty()) {
                    writeError(requestId, "No packet is waiting");
                    sender.sendMessage("YanixLib: no packet is waiting for " + player.getName() + ".");
                    return;
                }
                String payload = queue.removeFirst();
                if (queue.isEmpty()) {
                    incomingPackets.remove(player.getUniqueId());
                }
                writeResponse(requestId, "status:\"ok\",player:" + snbtString(player.getName())
                        + ",payload:" + snbtString(payload));
                sender.sendMessage("YanixLib: received one packet from " + player.getName() + ".");
            }
            default -> throw new IllegalArgumentException("Usage: /yanixlib packet <send|receive> ...");
        }
    }

    private void handleFile(CommandSender sender, String[] args) throws IOException {
        if (args.length < 2) {
            throw new IllegalArgumentException("Usage: /yanixlib file <read|write> ...");
        }
        switch (args[1].toLowerCase()) {
            case "read" -> {
                if (args.length < 4) {
                    throw new IllegalArgumentException("/yanixlib file read <request-id> <relative-path>");
                }
                String requestId = validateRequestId(args[2]);
                Path path = resolveReadablePath(joinArgs(args, 3));
                long size = Files.size(path);
                if (size > MAX_TEXT_BYTES) {
                    throw new IOException("File exceeds the " + MAX_TEXT_BYTES + "-byte limit");
                }
                String content = Files.readString(path, StandardCharsets.UTF_8);
                ensureTextSize(content, "File");
                writeResponse(requestId, "status:\"ok\",content:" + snbtString(content));
                sender.sendMessage("YanixLib: file read (" + requestId + ").");
            }
            case "write" -> {
                if (args.length < 5) {
                    throw new IllegalArgumentException(
                            "/yanixlib file write <request-id> <relative-path> <content>");
                }
                String requestId = validateRequestId(args[2]);
                String relativePath = args[3];
                String content = joinArgs(args, 4);
                ensureTextSize(content, "File");
                Path path = resolveWritablePath(relativePath);
                Files.writeString(path, content, StandardCharsets.UTF_8,
                        StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING, StandardOpenOption.WRITE);
                writeResponse(requestId, "status:\"ok\",bytes:"
                        + content.getBytes(StandardCharsets.UTF_8).length);
                sender.sendMessage("YanixLib: file written (" + requestId + ").");
            }
            default -> throw new IllegalArgumentException("Usage: /yanixlib file <read|write> ...");
        }
    }

    private void clearResponse(CommandSender sender, String[] args) {
        requireLength(args, 2, "/yanixlib clear <request-id>");
        String requestId = validateRequestId(args[1]);
        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(),
                "data remove storage " + STORAGE + " responses." + requestId)) {
            throw new IllegalStateException("Could not clear YanixLib response " + requestId);
        }
        sender.sendMessage("YanixLib: response cleared (" + requestId + ").");
    }

    private void writeCommandError(String[] args, String message) {
        String requestId = switch (args[0].toLowerCase()) {
            case "time" -> args.length > 1 ? args[1] : null;
            case "packet" -> args.length > 3 ? args[3] : null;
            case "file" -> args.length > 2 ? args[2] : null;
            default -> null;
        };
        if (requestId == null) {
            return;
        }
        try {
            requestId = validateRequestId(requestId);
        } catch (IllegalArgumentException exception) {
            return;
        }
        try {
            writeError(requestId, message);
        } catch (IllegalStateException exception) {
            getLogger().severe("Could not write command error response: " + exception.getMessage());
        }
    }

    private Path resolveReadablePath(String relativePath) throws IOException {
        Path root = getDataFolder().toPath().toRealPath();
        Path candidate = resolveRelativePath(root, relativePath);
        if (Files.isSymbolicLink(candidate)) {
            throw new IOException("Symbolic links are not allowed");
        }
        Path realPath = candidate.toRealPath();
        if (!realPath.startsWith(root) || !Files.isRegularFile(realPath, LinkOption.NOFOLLOW_LINKS)) {
            throw new IOException("Path is not a regular file inside the YanixLib data directory");
        }
        return realPath;
    }

    private Path resolveWritablePath(String relativePath) throws IOException {
        Path root = getDataFolder().toPath().toRealPath();
        Path candidate = resolveRelativePath(root, relativePath);
        Path parent = candidate.getParent();
        Path cursor = root;
        Path relativeParent = root.relativize(parent);
        for (Path segment : relativeParent) {
            cursor = cursor.resolve(segment);
            try {
                Files.createDirectory(cursor);
            } catch (FileAlreadyExistsException ignored) {
                if (!Files.isDirectory(cursor, LinkOption.NOFOLLOW_LINKS)) {
                    throw new IOException("Parent path is not a directory");
                }
            }
            if (Files.isSymbolicLink(cursor) || !cursor.toRealPath().startsWith(root)) {
                throw new IOException("Symbolic links are not allowed");
            }
        }
        if (Files.isSymbolicLink(candidate)) {
            throw new IOException("Symbolic links are not allowed");
        }
        return candidate;
    }

    private Path resolveRelativePath(Path root, String value) {
        Path relative = Path.of(value);
        if (relative.isAbsolute() || relative.getNameCount() == 0) {
            throw new IllegalArgumentException("File path must be relative to the YanixLib data directory");
        }
        for (Path segment : relative) {
            if (segment.toString().equals("..") || segment.toString().equals(".")) {
                throw new IllegalArgumentException("File path cannot contain '.' or '..' segments");
            }
        }
        Path candidate = root.resolve(relative).normalize();
        if (!candidate.startsWith(root) || candidate.equals(root)) {
            throw new IllegalArgumentException("File path must stay inside the YanixLib data directory");
        }
        return candidate;
    }

    private void writeResponse(String requestId, String fields) {
        String command = "data modify storage " + STORAGE + " responses." + requestId + " set value {"
                + fields + "}";
        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(), command)) {
            throw new IllegalStateException("Could not write YanixLib response " + requestId);
        }
    }

    private void writeError(String requestId, String message) {
        String safeMessage = message == null || message.isBlank() ? "Operation failed" : message;
        writeResponse(requestId, "status:\"error\",message:" + snbtString(safeMessage));
    }

    private static URI validateTimeEndpoint(String value) {
        URI endpoint = URI.create(value);
        if (!"https".equalsIgnoreCase(endpoint.getScheme()) || endpoint.getHost() == null
                || endpoint.getUserInfo() != null) {
            throw new IllegalArgumentException("time-endpoint must be an HTTPS URL without user information");
        }
        return endpoint;
    }

    private static String validateRequestId(String value) {
        if (!value.matches("[a-z][a-z0-9_-]{0,31}")) {
            throw new IllegalArgumentException("Request id must match [a-z][a-z0-9_-]{0,31}");
        }
        return value;
    }

    private static String snbtString(String value) {
        if (value.indexOf('\0') >= 0) {
            throw new IllegalArgumentException("Text cannot contain a NUL character");
        }
        return "\"" + value.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
    }

    private static void ensureTextSize(String value, String label) {
        if (value.getBytes(StandardCharsets.UTF_8).length > MAX_TEXT_BYTES) {
            throw new IllegalArgumentException(label + " exceeds the " + MAX_TEXT_BYTES + "-byte limit");
        }
    }

    private static String joinArgs(String[] args, int start) {
        return String.join(" ", java.util.Arrays.copyOfRange(args, start, args.length));
    }

    private static void requireLength(String[] args, int expected, String usage) {
        if (args.length != expected) {
            throw new IllegalArgumentException("Usage: " + usage);
        }
    }

    private static void sendUsage(CommandSender sender) {
        sender.sendMessage("YanixLib: /yanixlib time <id>");
        sender.sendMessage("YanixLib: /yanixlib packet <send|receive> ...");
        sender.sendMessage("YanixLib: /yanixlib file <read|write> ...");
        sender.sendMessage("YanixLib: /yanixlib clear <id>");
    }
}
