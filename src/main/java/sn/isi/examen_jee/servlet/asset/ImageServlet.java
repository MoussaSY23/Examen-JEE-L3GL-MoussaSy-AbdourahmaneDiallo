package sn.isi.examen_jee.servlet.asset;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.InputStream;
import java.net.URLConnection;

@WebServlet("/images/*")
public class ImageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // pathInfo begins with /<path>
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || "/".equals(pathInfo)) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        // Normalize: allow subdirectories but prevent path traversal
        String relPath = pathInfo.startsWith("/") ? pathInfo.substring(1) : pathInfo; // e.g. logos/logo.png
        relPath = relPath.replace('\\', '/');
        if (relPath.contains("..")) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        InputStream in = null;
        String mime = URLConnection.guessContentTypeFromName(relPath);
        if (mime == null) mime = "image/jpeg";

        // 1) Try from WEB-INF/images (private assets)
        String privatePath = "/WEB-INF/images/" + relPath;
        in = getServletContext().getResourceAsStream(privatePath);

        // 2) Fallback to public /images directory under webapp
        if (in == null) {
            String publicPath = "/images/" + relPath; // e.g. webapp/images/...
            in = getServletContext().getResourceAsStream(publicPath);
        }

        if (in == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        try (InputStream is = in) {
            resp.setContentType(mime);
            resp.setHeader("Cache-Control", "public, max-age=86400");
            is.transferTo(resp.getOutputStream());
        }
    }
}
