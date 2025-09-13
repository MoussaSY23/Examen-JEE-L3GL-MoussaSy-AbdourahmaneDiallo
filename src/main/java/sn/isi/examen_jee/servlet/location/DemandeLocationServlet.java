package sn.isi.examen_jee.servlet.location;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.DemandeLocationDAO;
import sn.isi.examen_jee.model.Appartement;
import sn.isi.examen_jee.model.DemandeLocation;
import sn.isi.examen_jee.model.Utilisateur;
import sn.isi.examen_jee.util.EmailUtil;

import jakarta.mail.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/locataire/demande-location")
public class DemandeLocationServlet extends HttpServlet {
    private EmailUtil emailUtil = new EmailUtil();

    private DemandeLocationDAO demandeLocationDAO;
    private AppartementDAO appartementDAO;


    private static final String SMTP_HOST = "smtp.gmail.com"; // remplacer par ton SMTP
    private static final String SMTP_PORT = "587"; // ou 465 selon SMTP
    private static final String EMAIL_USERNAME = "symou104@gmail.com"; // ton email
    private static final String EMAIL_PASSWORD = "hzszwimqiwdwzaef"; // mot de passe ou token SMTP

    @Override
    public void init() {
        demandeLocationDAO = new DemandeLocationDAO();
        appartementDAO = new AppartementDAO();
    }

    /**
     * 🔹 GET → Afficher mes demandes et suggestions
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur locataire = (Utilisateur) session.getAttribute("user");

        // Récupérer les demandes du locataire connecté
        List<DemandeLocation> demandes = demandeLocationDAO.findByLocataire(locataire.getId());
        req.setAttribute("demandes", demandes);

        // Suggestions: appartements LIBRE différents de ceux déjà demandés
        List<Appartement> libres = appartementDAO.findAvailable();
        if (demandes != null && !demandes.isEmpty()) {
            var demandedIds = demandes.stream()
                    .map(d -> d.getAppartement() != null ? d.getAppartement().getId() : null)
                    .filter(id -> id != null)
                    .collect(Collectors.toSet());
            libres = libres.stream()
                    .filter(a -> a != null && !demandedIds.contains(a.getId()))
                    .limit(6)
                    .collect(Collectors.toList());
        } else {
            libres = libres.stream().limit(6).collect(Collectors.toList());
        }
        req.setAttribute("suggestions", libres);

        req.getRequestDispatcher("/WEB-INF/views/locataire/mes_demandes.jsp").forward(req, resp);
    }

    /**
     * 🔹 POST → Envoyer une demande pour un appartement + envoyer un email
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Utilisateur locataire = (Utilisateur) session.getAttribute("user");

        String appartementIdParam = req.getParameter("appartementId");
        Long appartementId = null;
        try {
            appartementId = Long.parseLong(appartementIdParam);
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/offres?error=appartement_invalide");
            return;
        }

        // Récupérer le vrai appartement via le DAO
        Appartement appartement = appartementDAO.findById(appartementId);
        if (appartement == null) {
            resp.sendRedirect(req.getContextPath() + "/offres?error=appartement_introuvable");
            return;
        }

        // Vérifier que l'appartement est libre
        if (!"LIBRE".equalsIgnoreCase(appartement.getStatut())) {
            resp.sendRedirect(req.getContextPath() + "/offres?error=appartement_non_libre");
            return;
        }

        // Créer la demande
        DemandeLocation demande = DemandeLocation.builder()
                .appartement(appartement)
                .locataire(locataire)
                .dateDemande(LocalDateTime.now())
                .statut("EN_ATTENTE")
                .build();

        demandeLocationDAO.save(demande);

        // 🔹 Envoyer un email de notification au locataire
        try {
            emailUtil.sendEmail(
                    locataire.getEmail(),
                    "Confirmation de votre demande de location",
                    "Bonjour " + locataire.getNom() + ",\n\n" +
                            "Votre demande pour l'appartement " + appartement.getNumero() +
                            " a été enregistrée avec succès. Le statut est EN ATTENTE.\n\n" +
                            "Merci de votre confiance."
            );
        } catch (MessagingException e) {
            e.printStackTrace(); // ou logger
        }

        resp.sendRedirect(req.getContextPath() + "/offres?success=demande_envoyee");
    }

    /**
     * 🔹 Méthode utilitaire pour envoyer un email
     */
//    private void sendEmail(String to, String subject, String content) throws MessagingException {
//        Properties props = new Properties();
//        props.put("mail.smtp.auth", "true");
//        props.put("mail.smtp.starttls.enable", "true");
//        props.put("mail.smtp.host", SMTP_HOST);
//        props.put("mail.smtp.port", SMTP_PORT);
//
//        Session session = Session.getInstance(props, new Authenticator() {
//            protected PasswordAuthentication getPasswordAuthentication() {
//                return new PasswordAuthentication(EMAIL_USERNAME, EMAIL_PASSWORD);
//            }
//        });
//
//        Message message = new MimeMessage(session);
//        message.setFrom(new InternetAddress(EMAIL_USERNAME));
//        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
//        message.setSubject(subject);
//        message.setText(content);
//
//        Transport.send(message);
//    }
}
