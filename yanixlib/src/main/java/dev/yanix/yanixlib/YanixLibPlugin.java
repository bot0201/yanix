package dev.yanix.yanixlib;

import java.util.Objects;

import org.bukkit.plugin.java.JavaPlugin;

public final class YanixLibPlugin extends JavaPlugin {
    private PluginMessageBridge packetBridge;
    private ExternalTimestampService timestampService;

    @Override
    public void onEnable() {
        saveDefaultConfig();

        DatapackStorage storage = new DatapackStorage();
        storage.initialize();

        timestampService = new ExternalTimestampService(this, storage,
                getConfig().getString("time-endpoint", "https://www.google.com/generate_204"));
        packetBridge = new PluginMessageBridge(this);
        packetBridge.register();

        PluginDataFiles fileStore = new PluginDataFiles(getDataFolder().toPath());
        YanixLibCommandExecutor commandExecutor =
                new YanixLibCommandExecutor(this, storage, packetBridge, timestampService, fileStore);
        Objects.requireNonNull(getCommand("yanixlib"), "Missing /yanixlib command").setExecutor(commandExecutor);

        getLogger().info("YanixLib enabled; datapack API storage is " + DatapackStorage.STORAGE_ID);
    }

    @Override
    public void onDisable() {
        if (packetBridge != null) {
            packetBridge.close();
        }
        if (timestampService != null) {
            timestampService.close();
        }
    }
}
