package sn.isi.examen_jee.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.dao.PaiementDAO;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.model.Paiement;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/locataire/paiements")
public class MesPaiementsServlet extends HttpServlet {

    private PaiementDAO paiementDAO;
    private LocationDAO locationDAO;

    @Override
    public void init() {
        paiementDAO = new PaiementDAO();
        locationDAO = new LocationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur locataire = (Utilisateur) session.getAttribute("user");

        // Récupérer toutes les locations actives du locataire
        List<Location> locations = locationDAO.findActiveByLocataire(locataire.getId());

        // Calcul dynamique du montant payé et solde restant
        Map<Long, Double> soldeRestantMap = new HashMap<>();
        Map<Long, Double> montantPayeMap = new HashMap<>();
        Map<Long, List<Paiement>> paiementsMap = new HashMap<>();

        for (Location loc : locations) {
            List<Paiement> paiements = paiementDAO.findByLocation(loc.getId());
            double totalPaye = paiements.stream().mapToDouble(Paiement::getMontant).sum();
            double soldeRestant = loc.getMontantTotal() - totalPaye;

            montantPayeMap.put(loc.getId(), totalPaye);
            soldeRestantMap.put(loc.getId(), soldeRestant);
            paiementsMap.put(loc.getId(), paiements);
        }

        req.setAttribute("locations", locations);
        req.setAttribute("paiementsMap", paiementsMap);
        req.setAttribute("montantPayeMap", montantPayeMap);
        req.setAttribute("soldeRestantMap", soldeRestantMap);

        req.getRequestDispatcher("/WEB-INF/views/locataire/mes_paiements.jsp").forward(req, resp);
    }
}
