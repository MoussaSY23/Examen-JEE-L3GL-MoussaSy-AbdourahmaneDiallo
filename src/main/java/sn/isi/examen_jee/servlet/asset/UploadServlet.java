package sn.isi.examen_jee.servlet.asset;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.*;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

/**
 * Serves files from the exploded webapp uploads folder reliably at /uploads/*.
 * This avoids container-specific static handling issues and gives us control
 * over security and caching.
 */
@WebServlet(name = "UploadServlet", urlPatterns = "/uploads/*")
public class UploadServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo(); // e.g. /appartements/abc.jpg
        if (pathInfo == null || "/".equals(pathInfo)) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // Normalize and prevent path traversal
        String relPath = pathInfo.startsWith("/") ? pathInfo.substring(1) : pathInfo;
        relPath = relPath.replace('\\', '/');
        if (relPath.contains("..")) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        // Resolve to physical file under the deployed webapp's uploads directory
        String base = getServletContext().getRealPath("/uploads");
        if (base == null) {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Uploads base not available");
            return;
        }
        Path filePath = Paths.get(base).resolve(relPath).normalize();

        // Ensure requested file remains within uploads directory
        if (!filePath.startsWith(Paths.get(base))) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (!Files.exists(filePath) || !Files.isRegularFile(filePath)) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String mime = URLConnection.guessContentTypeFromName(filePath.getFileName().toString());
        if (mime == null) mime = Files.probeContentType(filePath);
        if (mime == null) mime = "application/octet-stream";

        resp.setContentType(mime);
        resp.setHeader("Cache-Control", "public, max-age=86400");

        try (OutputStream out = resp.getOutputStream()) {
            Files.copy(filePath, out);
        }
    }
}
