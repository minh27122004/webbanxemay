package com.gr25.thinkpro.service;


import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

@Service
public class UploadService {
    private static final Set<String> ALLOWED_EXTENSIONS = Set.of("jpg", "jpeg", "png", "webp", "gif");
    private static final Set<String> ALLOWED_CONTENT_TYPES = Set.of(
            "image/jpeg",
            "image/png",
            "image/webp",
            "image/gif"
    );

    private final Path imageRoot;

    public UploadService(@Value("${app.upload.image-root:./uploads/images}") String imageRoot) {
        this.imageRoot = Paths.get(imageRoot).toAbsolutePath().normalize();
    }

    public String handleSaveUploadFile(MultipartFile file, String targetFolder) {
        if (file == null || file.isEmpty()) {
            return "";
        }

        String extension = resolveExtension(file);
        String finalName = UUID.randomUUID() + "." + extension;
        Path targetDirectory = imageRoot.resolve(sanitizeFolder(targetFolder)).normalize();
        Path targetFile = targetDirectory.resolve(finalName).normalize();

        if (!targetFile.startsWith(targetDirectory)) {
            throw new IllegalArgumentException("Đường dẫn tải lên không hợp lệ");
        }

        try {
            Files.createDirectories(targetDirectory);
            Files.copy(file.getInputStream(), targetFile);
        } catch (IOException e) {
            throw new UncheckedIOException("Không thể lưu file tải lên", e);
        }

        return finalName;
    }

    private String resolveExtension(MultipartFile file) {
        String contentType = file.getContentType() == null ? "" : file.getContentType().toLowerCase(Locale.ROOT);
        if (!ALLOWED_CONTENT_TYPES.contains(contentType)) {
            throw new IllegalArgumentException("Chỉ cho phép ảnh JPG, PNG, WEBP và GIF");
        }

        String originalFilename = file.getOriginalFilename() == null ? "" : file.getOriginalFilename();
        int dotIndex = originalFilename.lastIndexOf('.');
        if (dotIndex < 0 || dotIndex == originalFilename.length() - 1) {
            throw new IllegalArgumentException("Ảnh tải lên phải có phần mở rộng file");
        }

        String extension = originalFilename.substring(dotIndex + 1).toLowerCase(Locale.ROOT);
        if (!ALLOWED_EXTENSIONS.contains(extension)) {
            throw new IllegalArgumentException("Chỉ cho phép ảnh JPG, PNG, WEBP và GIF");
        }
        return extension;
    }

    private String sanitizeFolder(String targetFolder) {
        if (targetFolder == null || !targetFolder.matches("[A-Za-z0-9_-]+")) {
            throw new IllegalArgumentException("Thư mục tải lên không hợp lệ");
        }
        return targetFolder;
    }
}
