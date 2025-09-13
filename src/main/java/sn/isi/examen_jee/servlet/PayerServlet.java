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
import sn.isi.examen_jee.util.EmailUtil;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/locataire/payer")
public class PayerServlet extends HttpServlet {

    private PaiementDAO paiementDAO;
    private LocationDAO locationDAO;

    @Override
    public void init() {
        paiementDAO = new PaiementDAO();
        locationDAO = new LocationDAO();
    }

    // Afficher la page de paiement
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String locationIdStr = req.getParameter("locationId");
        if (locationIdStr == null) {
            resp.sendRedirect(req.getContextPath() + "/locataire/mes_paiements");
            return;
        }

        Long locationId = Long.parseLong(locationIdStr);
        Location loc = locationDAO.findByIdWithPaiements(locationId);
        if (loc == null) {
            resp.sendRedirect(req.getContextPath() + "/locataire/mes_paiements");
            return;
        }

        req.setAttribute("location", loc);
        req.getRequestDispatcher("/WEB-INF/views/locataire/payer.jsp").forward(req, resp);
    }

    // Enregistrer le paiement
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur locataire = (Utilisateur) session.getAttribute("user");
        try {
            Long locationId = Long.parseLong(req.getParameter("locationId"));
            double montant = Double.parseDouble(req.getParameter("montant"));
            String mode = req.getParameter("modePaiement");

            // Charger la location avec ses paiements pour calcul fiable
            Location loc = locationDAO.findByIdWithPaiements(locationId);
            if (loc == null || !loc.getLocataire().getId().equals(locataire.getId())) {
                resp.sendRedirect(req.getContextPath() + "/locataire/mes_paiements");
                return;
            }

            // Calcul du solde du mois courant côté serveur
            java.time.YearMonth now = java.time.YearMonth.now();
            double payeCeMois = 0.0;
            if (loc.getPaiements() != null) {
                payeCeMois = loc.getPaiements().stream()
                        .filter(p -> p.getDatePaiement() != null && java.time.YearMonth.from(p.getDatePaiement()).equals(now))
                        .mapToDouble(Paiement::getMontant)
                        .sum();
            }
            double soldeCourant = Math.max(0, loc.getMontant() - payeCeMois);

            if (montant <= 0 || montant > soldeCourant) {
                resp.sendRedirect(req.getContextPath() + "/locataire/payer?locationId=" + locationId + "&error=Montant invalide (%20max:%20" + soldeCourant + ")");
                return;
            }

            // Enregistrer le paiement
            Paiement paiement = Paiement.builder()
                    .datePaiement(LocalDate.now())
                    .montant(montant)
                    .modePaiement(mode)
                    .location(loc)
                    .build();
            paiementDAO.save(paiement);

            // Générer un reçu PDF et tenter l'envoi par email
            try {
                String baseDir = req.getServletContext().getRealPath("/uploads/factures/");
                java.io.File dir = new java.io.File(baseDir);
                if (!dir.exists()) dir.mkdirs();
                String filename = String.format("recu_location_%d_%s.pdf", loc.getId(), java.time.LocalDate.now().toString());
                String path = new java.io.File(dir, filename).getAbsolutePath();
                sn.isi.examen_jee.util.FactureUtil.generatePDF(loc, path, false);

                // Envoi du reçu par email (meilleure UX)
                try {
                    String to = loc.getLocataire() != null ? loc.getLocataire().getEmail() : ((Utilisateur) session.getAttribute("user")).getEmail();
                    if (to != null && !to.isEmpty()) {
                        String subject = "Reçu de paiement - Location #" + loc.getId();
                        String content = "Bonjour,\n\n" +
                                "Nous confirmons la réception de votre paiement de " + montant + " FCFA (" + mode + ") le " + java.time.LocalDate.now() + ".\n" +
                                "Vous trouverez en pièce jointe le reçu de votre contrat (Location #" + loc.getId() + ").\n\n" +
                                "Cordialement,\nIMMOBILIER PLUS";
                        new EmailUtil().sendEmailWithAttachment(to, subject, content, path, filename);
                    }
                } catch (Exception mailEx) {
                    mailEx.printStackTrace();
                }
            } catch (Exception e) {
                // On log l'erreur mais on n'empêche pas la suite du flux utilisateur
                e.printStackTrace();
            }

            resp.sendRedirect(req.getContextPath() + "/locataire/paiements?success=1");
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/locataire/paiements?error=Paiement%20non%20enregistr%C3%A9");
        }
    }
}
