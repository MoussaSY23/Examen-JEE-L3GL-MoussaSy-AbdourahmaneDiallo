package sn.isi.examen_jee.servlet.location;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.DemandeLocationDAO;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.model.DemandeLocation;
import sn.isi.examen_jee.model.Utilisateur;

import jakarta.mail.*;
import sn.isi.examen_jee.util.EmailUtil;
import sn.isi.examen_jee.util.FactureUtil;

import java.io.IOException;
import java.io.File;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/gerant/locations")
public class GerantLocationsServlet extends HttpServlet {

    private DemandeLocationDAO demandeLocationDAO;
    private LocationDAO locationDAO;

    @Override
    public void init() {
        demandeLocationDAO = new DemandeLocationDAO();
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

        Utilisateur gerant = (Utilisateur) session.getAttribute("user");
        if (!"GERANT".equalsIgnoreCase(gerant.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return;
        }

        // Récupérer toutes les demandes pour les appartements du gérant
        List<DemandeLocation> demandes = demandeLocationDAO.findByGerant(gerant.getId());
        req.setAttribute("demandes", demandes);

        // Statistiques rapides
        long totalDemandes = demandes.size();
        long demandesEnAttente = demandes.stream().filter(d -> "EN_ATTENTE".equalsIgnoreCase(d.getStatut())).count();

        req.setAttribute("totalDemandes", totalDemandes);
        req.setAttribute("demandesEnAttente", demandesEnAttente);

        req.getRequestDispatcher("/WEB-INF/views/gerant/locations.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur gerant = (Utilisateur) session.getAttribute("user");
        if (!"GERANT".equalsIgnoreCase(gerant.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return;
        }

        String action = req.getParameter("action");
        String demandeIdStr = req.getParameter("demandeId");

        if (demandeIdStr == null || action == null) {
            resp.sendRedirect(req.getContextPath() + "/gerant/locations?error=param_invalide");
            return;
        }

        Long demandeId = Long.parseLong(demandeIdStr);
        DemandeLocation demande = demandeLocationDAO.findById(demandeId);

        if (demande == null) {
            resp.sendRedirect(req.getContextPath() + "/gerant/locations?error=demande_introuvable");
            return;
        }

        switch (action) {
            case "accepter":
                // Vérifier que la demande est encore en attente
                if (!"EN_ATTENTE".equalsIgnoreCase(demande.getStatut())) {
                    resp.sendRedirect(req.getContextPath() + "/gerant/locations?error=demande_non_attente");
                    return;
                }
                demande.setStatut("ACCEPTEE");
                demandeLocationDAO.update(demande);

                // Créer la location
                Location location = Location.builder()
                        .appartement(demande.getAppartement())
                        .locataire(demande.getLocataire())
                        .dateDebut(java.time.LocalDate.now())
                        .dateFin(java.time.LocalDate.now().plusMonths(12))
                        .montant(demande.getAppartement().getLoyer())
                        .statut("EN_COURS")
                        .build();
                locationDAO.save(location);

                // Mettre l'appartement en LOUE
                demande.getAppartement().setStatut("LOUE");
                new AppartementDAO().update(demande.getAppartement());

                // Générer une pré-facture PDF et l'envoyer par email au locataire
                try {
                    String dirPath = req.getServletContext().getRealPath("/uploads/factures/");
                    File dir = new File(dirPath);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    String fileName = "prefacture_" + location.getId() + ".pdf";
                    String fullPath = dirPath + File.separator + fileName;

                    // Générer la pré-facture
                    FactureUtil.generatePDF(location, fullPath, true);

                    // Envoyer l'email avec la pièce jointe
                    String subject = "Pré-facture de votre location";
                    String content = "Bonjour " + demande.getLocataire().getNom() + ",\n\n" +
                            "Votre demande pour l'appartement " + demande.getAppartement().getNumero() +
                            " a été acceptée. Veuillez procéder au paiement.\n\n" +
                            "Vous trouverez en pièce jointe la pré-facture.\n\nCordialement.";
                    new EmailUtil().sendEmailWithAttachment(
                            demande.getLocataire().getEmail(),
                            subject,
                            content,
                            fullPath,
                            fileName
                    );
                } catch (Exception e) {
                    e.printStackTrace();
                    resp.sendRedirect(req.getContextPath() + "/gerant/locations?error=email_facture");
                    return;
                }

                break;

            case "refuser":
                demande.setStatut("REFUSEE");
                demandeLocationDAO.update(demande);
                break;
        }

        resp.sendRedirect(req.getContextPath() + "/gerant/locations?success=action_effectuee");
    }
}

