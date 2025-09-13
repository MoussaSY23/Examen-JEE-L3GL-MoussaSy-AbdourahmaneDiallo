package sn.isi.examen_jee.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String path = req.getRequestURI().substring(req.getContextPath().length());

        boolean isPublic = path == null || path.isEmpty() || "/".equals(path) || "/index.jsp".equalsIgnoreCase(path)
                || path.startsWith("/login")
                || path.startsWith("/register")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/images/")
                || path.startsWith("/uploads/")
                || path.startsWith("/offres")
                || path.startsWith("/vitrine");

        if (isPublic) {
            chain.doFilter(request, response);
            return;
        }

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur user = (Utilisateur) session.getAttribute("user");
        String role = user.getRole() == null ? "" : user.getRole().trim();

        if (path.startsWith("/admin")) {
            if (!"ADMIN".equalsIgnoreCase(role) && !"GERANT".equalsIgnoreCase(role)) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
        }

        if (path.startsWith("/gerant") && !"GERANT".equalsIgnoreCase(role)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (path.startsWith("/locataire") && !"LOCATAIRE".equalsIgnoreCase(role)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (path.startsWith("/appartements") && !"LOCATAIRE".equalsIgnoreCase(role)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        chain.doFilter(request, response);
    }
}
