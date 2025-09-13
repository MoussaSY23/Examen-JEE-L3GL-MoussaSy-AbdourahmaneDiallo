package sn.isi.examen_jee.servlet.appartement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.model.Appartement;

import java.io.IOException;

@WebServlet("/appartements/details")
public class AppartementDetailsPublicServlet extends HttpServlet {
    private AppartementDAO appartementDAO;

    @Override
    public void init() {
        appartementDAO = new AppartementDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        Long id = null;
        try { id = Long.parseLong(idParam); } catch (Exception ignored) {}
        if (id == null) {
            resp.sendRedirect(req.getContextPath() + "/offres");
            return;
        }
        Appartement app = appartementDAO.findByIdWithImmeuble(id);
        if (app == null) {
            resp.sendRedirect(req.getContextPath() + "/offres");
            return;
        }
        req.setAttribute("appartement", app);
        req.getRequestDispatcher("/WEB-INF/views/locataire/appartement-details.jsp").forward(req, resp);
    }
}
