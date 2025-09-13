package sn.isi.examen_jee.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.dao.PaiementDAO;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.model.Paiement;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;
import java.util.stream.Collectors;

@WebServlet("/gerant/paiements")
public class PaiementServlet extends HttpServlet {
    private PaiementDAO paiementDAO;
    private LocationDAO locationDAO;
    private ImmeubleDAO immeubleDAO;

    @Override
    public void init() {
        paiementDAO = new PaiementDAO();
        locationDAO = new LocationDAO();
        immeubleDAO = new ImmeubleDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        Utilisateur user = (Utilisateur) session.getAttribute("user");
        if (!"GERANT".equalsIgnoreCase(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé au gérant");
            return;
        }

        String locationIdStr = req.getParameter("locationId");
        if (locationIdStr == null || locationIdStr.isEmpty()) {
            // Mode tableau de bord gérant (toutes les locations de ses immeubles)
            List<Paiement> paiements = paiementDAO.findByGerant(user.getId());
            List<Location> locationsEnCours = locationDAO.findOngoingByGerant(user.getId());
            var immeubles = immeubleDAO.findByGerantWithAppartements(user.getId());
            // Construire un mapping appartement -> location EN_COURS
            Map<Long, Long> ongoingLocByApp = new LinkedHashMap<>();
            immeubles.stream().flatMap(i -> i.getAppartements().stream()).forEach(ap -> {
                var loc = locationDAO.findOngoingByAppartement(ap.getId());
                if (loc != null) ongoingLocByApp.put(ap.getId(), loc.getId());
            });

            double totalPaye = paiements.stream().mapToDouble(Paiement::getMontant).sum();

            // Loyer attendu (somme des loyers pour les locations EN_COURS)
            double loyerAttendu = locationsEnCours.stream().mapToDouble(Location::getMontant).sum();

            // Somme des paiements du mois courant
            YearMonth now = YearMonth.now();
            double totalPayeMois = paiements.stream()
                    .filter(p -> p.getDatePaiement() != null && YearMonth.from(p.getDatePaiement()).equals(now))
                    .mapToDouble(Paiement::getMontant)
                    .sum();
            double soldeRestant = Math.max(0, loyerAttendu - totalPayeMois);

            // Données pour graphique: 6 derniers mois
            Map<YearMonth, Double> parMois = new LinkedHashMap<>();
            for (int i = 5; i >= 0; i--) {
                YearMonth ym = now.minusMonths(i);
                parMois.put(ym, 0.0);
            }
            paiements.forEach(p -> {
                if (p.getDatePaiement() != null) {
                    YearMonth ym = YearMonth.from(p.getDatePaiement());
                    if (parMois.containsKey(ym)) {
                        parMois.put(ym, parMois.get(ym) + p.getMontant());
                    }
                }
            });

            String moisLabels = parMois.keySet().stream()
                    .map(ym -> '"' + ym.getMonth().toString().substring(0, 3) + '"')
                    .collect(Collectors.joining(", ", "[", "]"));
            String montantsParMois = parMois.values().stream()
                    .map(v -> String.format(java.util.Locale.US, "%.2f", v))
                    .collect(Collectors.joining(", ", "[", "]"));

            // KPIs immeubles / appartements
            long nbImmeubles = immeubles.size();
            long nbAppartements = immeubles.stream().flatMap(i -> i.getAppartements().stream()).count();
            long nbLibres = immeubles.stream().flatMap(i -> i.getAppartements().stream())
                    .filter(a -> a.getStatut() != null && a.getStatut().equalsIgnoreCase("LIBRE")).count();
            long nbLoues = immeubles.stream().flatMap(i -> i.getAppartements().stream())
                    .filter(a -> a.getStatut() != null && a.getStatut().equalsIgnoreCase("LOUE")).count();

            // Top locataires par montant payé (5 premiers)
            Map<String, Double> topMap = new LinkedHashMap<>();
            paiements.stream()
                    .collect(Collectors.groupingBy(
                            p -> {
                                var l = p.getLocation();
                                var locataire = l != null ? l.getLocataire() : null;
                                return locataire != null ? (locataire.getNom() + " " + (locataire.getPrenom() != null ? locataire.getPrenom() : "")) : "Inconnu";
                            },
                            Collectors.summingDouble(Paiement::getMontant)
                    ))
                    .entrySet().stream()
                    .sorted((e1, e2) -> Double.compare(e2.getValue(), e1.getValue()))
                    .limit(5)
                    .forEach(e -> topMap.put(e.getKey(), e.getValue()));

            req.setAttribute("paiements", paiements);
            req.setAttribute("totalPaye", totalPaye);
            req.setAttribute("loyerAttendu", loyerAttendu);
            req.setAttribute("soldeRestant", soldeRestant);
            req.setAttribute("moisLabels", moisLabels);
            req.setAttribute("montantsParMois", montantsParMois);
            req.setAttribute("nbImmeubles", nbImmeubles);
            req.setAttribute("nbAppartements", nbAppartements);
            req.setAttribute("nbLibres", nbLibres);
            req.setAttribute("nbLoues", nbLoues);
            req.setAttribute("immeubles", immeubles);
            req.setAttribute("ongoingLocByApp", ongoingLocByApp);
            req.setAttribute("topLocataires", topMap);

            req.getRequestDispatcher("/WEB-INF/views/gerant/paiements.jsp").forward(req, resp);
            return;
        }

        // Mode par location
        Long locationId;
        try {
            locationId = Long.parseLong(locationIdStr);
        } catch (NumberFormatException ex) {
            resp.sendRedirect(req.getContextPath() + "/gerant/locations?error=locationId_invalide");
            return;
        }
        Location location = locationDAO.findById(locationId);
        List<Paiement> paiements = paiementDAO.findByLocation(locationId);
        var immeubles = immeubleDAO.findByGerantWithAppartements(user.getId());

        // Totaux et graphique pour cette location
        double totalPaye = paiements.stream().mapToDouble(Paiement::getMontant).sum();
        double loyerAttendu = location != null ? location.getMontant() : 0;
        YearMonth now = YearMonth.now();
        double totalPayeMois = paiements.stream()
                .filter(p -> p.getDatePaiement() != null && YearMonth.from(p.getDatePaiement()).equals(now))
                .mapToDouble(Paiement::getMontant)
                .sum();
        double soldeRestant = Math.max(0, loyerAttendu - totalPayeMois);

        Map<YearMonth, Double> parMois = new LinkedHashMap<>();
        for (int i = 5; i >= 0; i--) {
            YearMonth ym = now.minusMonths(i);
            parMois.put(ym, 0.0);
        }
        paiements.forEach(p -> {
            if (p.getDatePaiement() != null) {
                YearMonth ym = YearMonth.from(p.getDatePaiement());
                if (parMois.containsKey(ym)) {
                    parMois.put(ym, parMois.get(ym) + p.getMontant());
                }
            }
        });
        String moisLabels = parMois.keySet().stream()
                .map(ym -> '"' + ym.getMonth().toString().substring(0, 3) + '"')
                .collect(Collectors.joining(", ", "[", "]"));
        String montantsParMois = parMois.values().stream()
                .map(v -> String.format(java.util.Locale.US, "%.2f", v))
                .collect(Collectors.joining(", ", "[", "]"));

        long nbImmeubles = immeubles.size();
        long nbAppartements = immeubles.stream().flatMap(i -> i.getAppartements().stream()).count();
        long nbLibres = immeubles.stream().flatMap(i -> i.getAppartements().stream())
                .filter(a -> a.getStatut() != null && a.getStatut().equalsIgnoreCase("LIBRE")).count();
        long nbLoues = immeubles.stream().flatMap(i -> i.getAppartements().stream())
                .filter(a -> a.getStatut() != null && a.getStatut().equalsIgnoreCase("LOUE")).count();

        Map<String, Double> topMap = new LinkedHashMap<>();
        paiements.stream()
                .collect(Collectors.groupingBy(
                        p -> {
                            var l = p.getLocation();
                            var locataire = l != null ? l.getLocataire() : null;
                            return locataire != null ? (locataire.getNom() + " " + (locataire.getPrenom() != null ? locataire.getPrenom() : "")) : "Inconnu";
                        },
                        Collectors.summingDouble(Paiement::getMontant)
                ))
                .entrySet().stream()
                .sorted((e1, e2) -> Double.compare(e2.getValue(), e1.getValue()))
                .limit(5)
                .forEach(e -> topMap.put(e.getKey(), e.getValue()));

        req.setAttribute("location", location);
        req.setAttribute("paiements", paiements);
        req.setAttribute("totalPaye", totalPaye);
        req.setAttribute("loyerAttendu", loyerAttendu);
        req.setAttribute("soldeRestant", soldeRestant);
        req.setAttribute("moisLabels", moisLabels);
        req.setAttribute("montantsParMois", montantsParMois);
        req.setAttribute("nbImmeubles", nbImmeubles);
        req.setAttribute("nbAppartements", nbAppartements);
        req.setAttribute("nbLibres", nbLibres);
        req.setAttribute("nbLoues", nbLoues);
        req.setAttribute("immeubles", immeubles);
        req.setAttribute("topLocataires", topMap);

        req.getRequestDispatcher("/WEB-INF/views/gerant/paiements.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        Utilisateur user = (Utilisateur) session.getAttribute("user");
        if (!"GERANT".equalsIgnoreCase(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès réservé au gérant");
            return;
        }
        try {
            Long locationId = Long.parseLong(req.getParameter("locationId"));
            double montant = Double.parseDouble(req.getParameter("montant"));
            String modePaiement = req.getParameter("modePaiement");

            Location location = locationDAO.findById(locationId);

            Paiement paiement = Paiement.builder()
                    .datePaiement(LocalDate.now())
                    .montant(montant)
                    .modePaiement(modePaiement)
                    .location(location)
                    .build();

            paiementDAO.save(paiement);

            resp.sendRedirect(req.getContextPath() + "/gerant/paiements?locationId=" + locationId);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Erreur lors de l'enregistrement du paiement.");
        }
    }
}

