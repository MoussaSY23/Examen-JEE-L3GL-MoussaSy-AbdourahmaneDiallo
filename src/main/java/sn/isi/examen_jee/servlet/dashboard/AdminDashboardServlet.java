package sn.isi.examen_jee.servlet.dashboard;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import sn.isi.examen_jee.dao.*;

@WebServlet("/admin/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    private final ImmeubleDAO immeubleDAO = new ImmeubleDAO();
    private final LocationDAO locationDAO = new LocationDAO();
    private final AppartementDAO appartementDAO = new AppartementDAO();
    private final PaiementDAO paiementDAO = new PaiementDAO();
    private final NotificationDAO notificationDAO = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Stats globales
        req.setAttribute("totalUsers", utilisateurDAO.countAll());
        req.setAttribute("totalImmeubles", immeubleDAO.countAll());
        req.setAttribute("totalLocations", locationDAO.countAll());
        req.setAttribute("totalPaiements", paiementDAO.countAll());

        // Stats avancées
        req.setAttribute("locationsEnCours", locationDAO.findOngoing().size());
        req.setAttribute("appartementsLibres", appartementDAO.findAvailable().size());

        // Notifications récentes (exemple : les 5 dernières)
        req.setAttribute("recentNotifications", notificationDAO.findByUser(((sn.isi.examen_jee.model.Utilisateur) session.getAttribute("user")).getId()));

        req.getRequestDispatcher("/WEB-INF/views/admin/admin-dashboard.jsp").forward(req, resp);
    }
}

