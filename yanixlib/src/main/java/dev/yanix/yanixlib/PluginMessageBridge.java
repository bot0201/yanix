package dev.yanix.yanixlib;

import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.plugin.messaging.PluginMessageListener;

final class PluginMessageBridge implements PluginMessageListener, Listener {
    static final String CHANNEL = "yanixlib:packet";
    private static final int MAX_TEXT_BYTES = 12 * 1024;
    private static final int MAX_QUEUED_PACKETS = 32;

    private final JavaPlugin plugin;
    private final Map<UUID, ArrayDeque<String>> incomingPackets = new HashMap<>();

    PluginMessageBridge(JavaPlugin plugin) {
        this.plugin = plugin;
    }

    void register() {
        plugin.getServer().getPluginManager().registerEvents(this, plugin);
        plugin.getServer().getMessenger().registerOutgoingPluginChannel(plugin, CHANNEL);
        plugin.getServer().getMessenger().registerIncomingPluginChannel(plugin, CHANNEL, this);
    }

    void close() {
        plugin.getServer().getMessenger().unregisterIncomingPluginChannel(plugin, CHANNEL, this);
        plugin.getServer().getMessenger().unregisterOutgoingPluginChannel(plugin, CHANNEL);
        incomingPackets.clear();
    }

    int send(Player target, String payload) {
        byte[] message = payload.getBytes(StandardCharsets.UTF_8);
        ensureTextSize(payload, "Packet");
        target.sendPluginMessage(plugin, CHANNEL, message);
        return message.length;
    }

    Optional<String> receive(Player player) {
        ArrayDeque<String> queue = incomingPackets.get(player.getUniqueId());
        if (queue == null || queue.isEmpty()) {
            return Optional.empty();
        }
        String payload = queue.removeFirst();
        if (queue.isEmpty()) {
            incomingPackets.remove(player.getUniqueId());
        }
        return Optional.of(payload);
    }

    @Override
    public void onPluginMessageReceived(String channel, Player player, byte[] message) {
        if (!CHANNEL.equals(channel)) {
            return;
        }
        if (message.length > MAX_TEXT_BYTES) {
            plugin.getLogger().warning("Rejected oversized packet from " + player.getName());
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
            plugin.getLogger().warning("Rejected non-UTF-8 packet from " + player.getName());
            return;
        }
        if (payload.indexOf('\0') >= 0) {
            plugin.getLogger().warning("Rejected packet containing NUL from " + player.getName());
            return;
        }

        ArrayDeque<String> queue = incomingPackets.computeIfAbsent(player.getUniqueId(), ignored -> new ArrayDeque<>());
        if (queue.size() >= MAX_QUEUED_PACKETS) {
            plugin.getLogger().warning("Rejected packet because " + player.getName() + "'s receive queue is full");
            return;
        }
        queue.addLast(payload);
    }

    @EventHandler
    public void onPlayerQuit(PlayerQuitEvent event) {
        incomingPackets.remove(event.getPlayer().getUniqueId());
    }

    private static void ensureTextSize(String value, String label) {
        if (value.getBytes(StandardCharsets.UTF_8).length > MAX_TEXT_BYTES) {
            throw new IllegalArgumentException(label + " exceeds the " + MAX_TEXT_BYTES + "-byte limit");
        }
    }
}
