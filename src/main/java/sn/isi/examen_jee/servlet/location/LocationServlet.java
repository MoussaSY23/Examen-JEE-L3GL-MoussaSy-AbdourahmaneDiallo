package sn.isi.examen_jee.servlet.location;

import jakarta.mail.MessagingException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.DemandeLocationDAO;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.dao.PaiementDAO;
import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.DemandeLocation;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.util.EmailUtil;
import sn.isi.examen_jee.util.FactureUtil;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/admin/locations")
public class LocationServlet extends HttpServlet {

    private LocationDAO locationDAO;
    private AppartementDAO appartementDAO;
    private UtilisateurDAO utilisateurDAO;
    private PaiementDAO paiementDAO;
    private DemandeLocationDAO demandeLocationDAO;
    private EmailUtil emailUtil;

    @Override
    public void init() {
        locationDAO = new LocationDAO();
        appartementDAO = new AppartementDAO();
        utilisateurDAO = new UtilisateurDAO();
        paiementDAO = new PaiementDAO();
        demandeLocationDAO = new DemandeLocationDAO();
        emailUtil = new EmailUtil();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null){
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("appartements", appartementDAO.findAvailable());
                req.setAttribute("locataires", utilisateurDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin/location/location-form.jsp").forward(req, resp);
                break;

            case "edit":
                Long idEdit = Long.parseLong(req.getParameter("id"));
                Location locationEdit = locationDAO.findById(idEdit);
                req.setAttribute("location", locationEdit);
                req.setAttribute("appartements", appartementDAO.findAll());
                req.setAttribute("locataires", utilisateurDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin/location/location-form.jsp").forward(req, resp);
                break;

            case "details":
                Long idDetails = Long.parseLong(req.getParameter("id"));
                Location locationDetails = locationDAO.findById(idDetails);
                req.setAttribute("location", locationDetails);
                req.setAttribute("paiements", paiementDAO.findByLocation(idDetails));
                req.getRequestDispatcher("/WEB-INF/views/admin/location/location-details.jsp").forward(req, resp);
                break;

            case "delete":
                Long idDelete = Long.parseLong(req.getParameter("id"));
                locationDAO.delete(idDelete);
                resp.sendRedirect(req.getContextPath() + "/admin/locations");
                break;

            case "accept": // accepter une demande
                Long demandeId = Long.parseLong(req.getParameter("demandeId"));
                DemandeLocation demande = demandeLocationDAO.findByIdAndLocataire(demandeId, demandeId); // à adapter si nécessaire
                if(demande != null && "EN_ATTENTE".equals(demande.getStatut())){
                    // Création location avec statut EN_ATTENTE_PAIEMENT
                    Location location = Location.builder()
                            .appartement(demande.getAppartement())
                            .locataire(demande.getLocataire())
                            .montant(demande.getAppartement().getLoyer())
                            .statut("EN_ATTENTE_PAIEMENT")
                            .dateDebut(LocalDate.now())
                            .dateFin(LocalDate.now().plusMonths(1))
                            .build();
                    locationDAO.save(location);

                    // Mettre à jour la demande
                    demande.setStatut("ACCEPTEE");
                    demandeLocationDAO.update(demande);

                    // Générer pré-facture PDF
                    String path = req.getServletContext().getRealPath("/uploads/factures/") + "prefacture_" + location.getId() + ".pdf";
                    try {
                        FactureUtil.generatePDF(location, path, true);

                        // Envoyer email au locataire
                        emailUtil.sendEmail(
                                demande.getLocataire().getEmail(),
                                "Pré-facture de votre location",
                                "Bonjour " + demande.getLocataire().getNom() + ",\n\n" +
                                        "Votre demande pour l'appartement " + demande.getAppartement().getNumero() +
                                        " a été acceptée. Veuillez procéder au paiement.\n\n" +
                                        "Pré-facture jointe."
                        );
                    } catch (Exception e) {
                        e.printStackTrace();
                    }

                    resp.sendRedirect(req.getContextPath() + "/admin/locations?success=demande_acceptee");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin/locations?error=demande_invalide");
                }
                break;

            default: // list
                List<Location> locations = locationDAO.findAll();
                req.setAttribute("locations", locations);

                // statistiques
                req.setAttribute("totalLocations", locationDAO.countAll());
                req.setAttribute("locationsEnCours", locationDAO.findOngoing().size());
                req.setAttribute("montantTotal", paiementDAO.findAll().stream().mapToDouble(p -> p.getMontant()).sum());
                req.setAttribute("locationsAnnulees", locations.stream().filter(l -> "ANNULE".equals(l.getStatut())).count());

                req.getRequestDispatcher("/WEB-INF/views/admin/locations/locations.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = req.getParameter("id") != null && !req.getParameter("id").isEmpty()
                ? Long.parseLong(req.getParameter("id"))
                : null;

        Long locataireId = Long.parseLong(req.getParameter("locataireId"));
        Long appartementId = Long.parseLong(req.getParameter("appartementId"));
        String statut = req.getParameter("statut");
        double montant = Double.parseDouble(req.getParameter("montant"));
        String dateDebut = req.getParameter("dateDebut");
        String dateFin = req.getParameter("dateFin");

        Location location = (id != null) ? locationDAO.findById(id) : new Location();
        location.setLocataire(utilisateurDAO.findById(locataireId));
        location.setAppartement(appartementDAO.findById(appartementId));
        location.setStatut(statut);
        location.setMontant(montant);
        location.setDateDebut(LocalDate.parse(dateDebut));
        location.setDateFin(LocalDate.parse(dateFin));

        if (id == null) {
            locationDAO.save(location);
        } else {
            locationDAO.update(location);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/locations");
    }
}
