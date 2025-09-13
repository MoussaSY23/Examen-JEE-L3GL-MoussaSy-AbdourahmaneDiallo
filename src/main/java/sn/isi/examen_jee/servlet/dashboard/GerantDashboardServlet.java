package sn.isi.examen_jee.servlet.dashboard;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.model.Utilisateur;
import sn.isi.examen_jee.model.Immeuble;

import java.io.IOException;
import java.util.List;

@WebServlet("/gerant/gerant-dashboard")
public class GerantDashboardServlet extends HttpServlet {

    private ImmeubleDAO immeubleDAO;
    private AppartementDAO appartementDAO;
    private LocationDAO locationDAO;

    @Override
    public void init() {
        immeubleDAO = new ImmeubleDAO();
        appartementDAO = new AppartementDAO();
        locationDAO = new LocationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur gerant = (Utilisateur) session.getAttribute("user");

        // Récupérer les immeubles du gérant
        List<Immeuble> immeubles = immeubleDAO.findByGerantWithAppartements(gerant.getId());

// Statistiques
        long nbImmeubles = immeubles.size();
        long nbAppartements = immeubles.stream()
                .flatMap(i -> i.getAppartements().stream())
                .count();
        long nbLocationsEnCours = immeubles.stream()
                .flatMap(i -> i.getAppartements().stream())
                .flatMap(a -> locationDAO.findByAppartement(a.getId()).stream())
                .filter(l -> "EN_COURS".equalsIgnoreCase(l.getStatut()))
                .count();


        req.setAttribute("immeubles", immeubles);
        req.setAttribute("nbImmeubles", nbImmeubles);
        req.setAttribute("nbAppartements", nbAppartements);
        req.setAttribute("nbLocationsEnCours", nbLocationsEnCours);

        req.getRequestDispatcher("/WEB-INF/views/gerant/gerant-dashboard.jsp").forward(req, resp);
    }
}
