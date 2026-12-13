package dev.yanix.yanixlib;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;

final class PluginDataFiles {
    private static final int MAX_TEXT_BYTES = 12 * 1024;

    private final Path dataFolder;

    PluginDataFiles(Path dataFolder) {
        this.dataFolder = dataFolder;
    }

    String read(String relativePath) throws IOException {
        Path path = resolveReadablePath(relativePath);
        long size = Files.size(path);
        if (size > MAX_TEXT_BYTES) {
            throw new IOException("File exceeds the " + MAX_TEXT_BYTES + "-byte limit");
        }
        String content = Files.readString(path, StandardCharsets.UTF_8);
        ensureTextSize(content);
        return content;
    }

    int write(String relativePath, String content) throws IOException {
        ensureTextSize(content);
        Path path = resolveWritablePath(relativePath);
        Files.writeString(path, content, StandardCharsets.UTF_8,
                StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING, StandardOpenOption.WRITE);
        return content.getBytes(StandardCharsets.UTF_8).length;
    }

    private Path resolveReadablePath(String relativePath) throws IOException {
        Path root = dataFolder.toRealPath();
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
        Path root = dataFolder.toRealPath();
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

    private static Path resolveRelativePath(Path root, String value) {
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

    private static void ensureTextSize(String value) {
        if (value.getBytes(StandardCharsets.UTF_8).length > MAX_TEXT_BYTES) {
            throw new IllegalArgumentException("File exceeds the " + MAX_TEXT_BYTES + "-byte limit");
        }
    }
}