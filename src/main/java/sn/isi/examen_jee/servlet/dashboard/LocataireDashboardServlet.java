package sn.isi.examen_jee.servlet.dashboard;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.model.Appartement;

import java.io.IOException;
import java.util.List;

@WebServlet("/locataire/locataire-dashboard")
public class LocataireDashboardServlet extends HttpServlet {
    private AppartementDAO appartementDAO;

    @Override
    public void init() {
        appartementDAO = new AppartementDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Optionnel: double vérification du rôle (le filtre s'en occupe déjà)
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Récupérer les appartements pour le carousel
        List<Appartement> appartements = appartementDAO.findAll();
        req.setAttribute("appartements", appartements);

        // Transférer vers la vue JSP qui est sous WEB-INF (non accessible directement)
        req.getRequestDispatcher("/WEB-INF/views/locataire/locataire-dashboard.jsp").forward(req, resp);
    }
}