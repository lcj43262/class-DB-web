package com.hospital.support;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletContext;
import javax.servlet.http.Part;

public final class UploadUtils {
    private UploadUtils() { }

    public static void save(ServletContext context, Part part, String fileName) throws IOException {
        String realPath = context.getRealPath("/images/uploads");
        if (realPath == null) {
            throw new IOException("The application must be deployed as an expanded web directory.");
        }
        File directory = new File(realPath);
        if (!directory.isDirectory() && !directory.mkdirs()) {
            throw new IOException("Cannot create upload directory: " + directory);
        }
        part.write(new File(directory, fileName).getAbsolutePath());
    }
}
