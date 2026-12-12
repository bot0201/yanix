package dev.yanix.yanixlib;

import org.bukkit.Bukkit;

final class DatapackStorage {
    static final String STORAGE_ID = "yanixlib:api";

    void initialize() {
        String command = "execute unless data storage " + STORAGE_ID + " responses run data modify storage "
                + STORAGE_ID + " responses set value {}";
        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(), command)) {
            throw new IllegalStateException("Could not initialize YanixLib datapack storage");
        }
    }

    void writeResponse(String requestId, String fields) {
        String command = "data modify storage " + STORAGE_ID + " responses." + requestId + " set value {"
                + fields + "}";
        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(), command)) {
            throw new IllegalStateException("Could not write YanixLib response " + requestId);
        }
    }

    void writeError(String requestId, String message) {
        String safeMessage = message == null || message.isBlank() ? "Operation failed" : message;
        writeResponse(requestId, "status:\"error\",message:" + snbtString(safeMessage));
    }

    void clearResponse(String requestId) {
        if (!Bukkit.dispatchCommand(Bukkit.getConsoleSender(),
                "data remove storage " + STORAGE_ID + " responses." + requestId)) {
            throw new IllegalStateException("Could not clear YanixLib response " + requestId);
        }
    }

    static String validateRequestId(String value) {
        if (!value.matches("[a-z][a-z0-9_-]{0,31}")) {
            throw new IllegalArgumentException("Request id must match [a-z][a-z0-9_-]{0,31}");
        }
        return value;
    }

    static String snbtString(String value) {
        if (value.indexOf('\0') >= 0) {
            throw new IllegalArgumentException("Text cannot contain a NUL character");
        }
        return "\"" + value.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
    }
}
