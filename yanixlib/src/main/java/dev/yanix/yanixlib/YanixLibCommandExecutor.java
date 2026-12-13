package dev.yanix.yanixlib;

import java.io.IOException;

import org.bukkit.command.Command;
import org.bukkit.command.CommandExecutor;
import org.bukkit.command.CommandSender;
import org.bukkit.entity.Player;
import org.bukkit.plugin.java.JavaPlugin;

final class YanixLibCommandExecutor implements CommandExecutor {
    private final JavaPlugin plugin;
    private final DatapackStorage storage;
    private final PluginMessageBridge packetBridge;
    private final ExternalTimestampService timestampService;
    private final PluginDataFiles fileStore;

    YanixLibCommandExecutor(JavaPlugin plugin, DatapackStorage storage, PluginMessageBridge packetBridge,
            ExternalTimestampService timestampService, PluginDataFiles fileStore) {
        this.plugin = plugin;
        this.storage = storage;
        this.packetBridge = packetBridge;
        this.timestampService = timestampService;
        this.fileStore = fileStore;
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
            plugin.getLogger().warning("Command failed: " + exception.getMessage());
            writeCommandError(args, exception.getMessage());
        }
        return true;
    }

    private void fetchTime(CommandSender sender, String[] args) {
        requireLength(args, 2, "/yanixlib time <request-id>");
        timestampService.fetch(DatapackStorage.validateRequestId(args[1]), sender);
    }

    private void handlePacket(CommandSender sender, String[] args) {
        if (args.length < 2) {
            throw new IllegalArgumentException("Usage: /yanixlib packet <send|receive> ...");
        }
        switch (args[1].toLowerCase()) {
            case "send" -> {
                if (args.length < 5) {
                    throw new IllegalArgumentException(
                            "Usage: /yanixlib packet send <player> <request-id> <payload>");
                }
                Player target = plugin.getServer().getPlayerExact(args[2]);
                if (target == null) {
                    throw new IllegalArgumentException("Player is not online: " + args[2]);
                }
                String requestId = DatapackStorage.validateRequestId(args[3]);
                String payload = joinArgs(args, 4);
                int bytes = packetBridge.send(target, payload);
                storage.writeResponse(requestId, "status:\"ok\",bytes:" + bytes);
                sender.sendMessage("YanixLib: packet sent to " + target.getName() + ".");
            }
            case "receive" -> {
                requireLength(args, 4, "/yanixlib packet receive <player> <request-id>");
                Player player = plugin.getServer().getPlayerExact(args[2]);
                if (player == null) {
                    throw new IllegalArgumentException("Player is not online: " + args[2]);
                }
                String requestId = DatapackStorage.validateRequestId(args[3]);
                String payload = packetBridge.receive(player).orElse(null);
                if (payload == null) {
                    storage.writeError(requestId, "No packet is waiting");
                    sender.sendMessage("YanixLib: no packet is waiting for " + player.getName() + ".");
                    return;
                }
                storage.writeResponse(requestId, "status:\"ok\",player:"
                        + DatapackStorage.snbtString(player.getName()) + ",payload:"
                        + DatapackStorage.snbtString(payload));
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
                String requestId = DatapackStorage.validateRequestId(args[2]);
                String content = fileStore.read(joinArgs(args, 3));
                storage.writeResponse(requestId, "status:\"ok\",content:" + DatapackStorage.snbtString(content));
                sender.sendMessage("YanixLib: file read (" + requestId + ").");
            }
            case "write" -> {
                if (args.length < 5) {
                    throw new IllegalArgumentException(
                            "/yanixlib file write <request-id> <relative-path> <content>");
                }
                String requestId = DatapackStorage.validateRequestId(args[2]);
                String content = joinArgs(args, 4);
                int bytes = fileStore.write(args[3], content);
                storage.writeResponse(requestId, "status:\"ok\",bytes:" + bytes);
                sender.sendMessage("YanixLib: file written (" + requestId + ").");
            }
            default -> throw new IllegalArgumentException("Usage: /yanixlib file <read|write> ...");
        }
    }

    private void clearResponse(CommandSender sender, String[] args) {
        requireLength(args, 2, "/yanixlib clear <request-id>");
        storage.clearResponse(DatapackStorage.validateRequestId(args[1]));
        sender.sendMessage("YanixLib: response cleared (" + args[1] + ").");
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
            requestId = DatapackStorage.validateRequestId(requestId);
        } catch (IllegalArgumentException exception) {
            return;
        }
        try {
            storage.writeError(requestId, message);
        } catch (IllegalStateException exception) {
            plugin.getLogger().severe("Could not write command error response: " + exception.getMessage());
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
