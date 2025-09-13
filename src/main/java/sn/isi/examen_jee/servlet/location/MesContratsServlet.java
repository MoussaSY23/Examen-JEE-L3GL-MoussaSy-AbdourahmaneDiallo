package sn.isi.examen_jee.servlet.location;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.util.List;

@WebServlet("/locataire/mes-contrats")
public class MesContratsServlet extends HttpServlet {

    private LocationDAO locationDAO;

    @Override
    public void init() {
        locationDAO = new LocationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur locataire = (Utilisateur) session.getAttribute("user");

        // Récupérer toutes les locations du locataire
        List<Location> locations = locationDAO.findByLocataire(locataire.getId());
        req.setAttribute("locations", locations);

        // Rediriger vers JSP
        req.getRequestDispatcher("/WEB-INF/views/locataire/mes_contrats.jsp").forward(req, resp);
    }
}

