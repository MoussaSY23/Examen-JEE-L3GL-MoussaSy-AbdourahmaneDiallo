package sn.isi.examen_jee.servlet.immeuble;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.model.Immeuble;

import java.io.IOException;

public class GerantImmeubleDetailsServlet extends HttpServlet {
    private ImmeubleDAO immeubleDAO;

    @Override
    public void init() {
        immeubleDAO = new ImmeubleDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        Long id = null;
        try { id = Long.parseLong(idParam); } catch (Exception ignored) {}
        if (id == null) {
            resp.sendRedirect(req.getContextPath() + "/gerant/gerant-dashboard");
            return;
        }
        Immeuble immeuble = immeubleDAO.findByIdWithAppartements(id);
        if (immeuble == null) {
            resp.sendRedirect(req.getContextPath() + "/gerant/gerant-dashboard?error=immeuble_introuvable");
            return;
        }
        req.setAttribute("immeuble", immeuble);
        // Réutilise la page de détails existante
        req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-details.jsp").forward(req, resp);
    }
}
