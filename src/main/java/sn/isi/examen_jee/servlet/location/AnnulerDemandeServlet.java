package sn.isi.examen_jee.servlet.location;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.DemandeLocationDAO;
import sn.isi.examen_jee.model.DemandeLocation;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;

@WebServlet("/locataire/annuler-demande")
public class AnnulerDemandeServlet extends HttpServlet {
    private DemandeLocationDAO demandeLocationDAO;

    @Override
    public void init() {
        demandeLocationDAO = new DemandeLocationDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        Utilisateur locataire = (Utilisateur) session.getAttribute("user");

        String idParam = req.getParameter("demandeId");
        Long demandeId = null;
        try { demandeId = Long.parseLong(idParam); } catch (Exception ignored) {}
        if (demandeId == null) {
            resp.sendRedirect(req.getContextPath() + "/locataire/demande-location?error=demande_invalide");
            return;
        }

        DemandeLocation d = demandeLocationDAO.findByIdAndLocataire(demandeId, locataire.getId());
        if (d == null) {
            resp.sendRedirect(req.getContextPath() + "/locataire/demande-location?error=non_autorise");
            return;
        }
        if (!"EN_ATTENTE".equalsIgnoreCase(d.getStatut())) {
            resp.sendRedirect(req.getContextPath() + "/locataire/demande-location?error=statut_non_annulable");
            return;
        }

        d.setStatut("ANNULEE");
        demandeLocationDAO.update(d);

        resp.sendRedirect(req.getContextPath() + "/locataire/demande-location?success=demande_annulee");
    }
}
