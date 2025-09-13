package sn.isi.examen_jee.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.Appartement;
import sn.isi.examen_jee.model.Immeuble;

import java.io.IOException;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;


public class VitrineServlet extends HttpServlet {

    public static class QuartierInfo {
        private final String nom;
        private final String imageImmeuble;
        private final long countAppartements;
        private final String link;

        public QuartierInfo(String nom, String imageImmeuble, long countAppartements, String link) {
            this.nom = nom;
            this.imageImmeuble = imageImmeuble;
            this.countAppartements = countAppartements;
            this.link = link;
        }

        public String getNom() { return nom; }
        public String getImageImmeuble() { return imageImmeuble; }
        public long getCountAppartements() { return countAppartements; }
        public String getLink() { return link; }
    }

    private AppartementDAO appartementDAO;
    private ImmeubleDAO immeubleDAO;
    private LocationDAO locationDAO;
    private UtilisateurDAO utilisateurDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        appartementDAO = new AppartementDAO();
        immeubleDAO = new ImmeubleDAO();
        locationDAO = new LocationDAO();
        utilisateurDAO = new UtilisateurDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Récupérer les appartements disponibles (vitrine: on met en avant des offres disponibles)
        List<Appartement> appartements = appartementDAO.findAvailable();

        // Mettre en avant les plus récents: flag "nouveau" sur les 5 derniers par id
        appartements.stream()
                .sorted(Comparator.comparing(Appartement::getId).reversed())
                .limit(5)
                .forEach(a -> a.setNouveau(true));

        // Compteurs dynamiques
        long nbAppartements = appartementDAO.countAll();
        long nbImmeubles = immeubleDAO.countAll();
        long nbLocations = locationDAO.countAll();
        long nbUtilisateurs = utilisateurDAO.countAll();

        // Quartiers distincts (approximés à partir du premier segment de l'adresse des immeubles)
        List<Immeuble> immeublesAll = immeubleDAO.findAll();
        Set<String> quartiersDistincts = immeublesAll.stream()
                .map(Immeuble::getAdresse)
                .filter(addr -> addr != null && !addr.isBlank())
                .map(addr -> {
                    String first = addr.split(",")[0].trim();
                    return first.toLowerCase(Locale.ROOT);
                })
                .filter(s -> !s.isBlank())
                .collect(Collectors.toSet());

        // Calculer les quartiers populaires (top 3) avec image d'un immeuble et total d'appartements
        var byQuartier = immeublesAll.stream()
                .filter(i -> i.getAdresse() != null && !i.getAdresse().isBlank())
                .collect(Collectors.groupingBy(i -> i.getAdresse().split(",")[0].trim().toLowerCase(Locale.ROOT)));

        List<QuartierInfo> topQuartiers = byQuartier.entrySet().stream()
                .map(entry -> {
                    String q = entry.getKey();
                    List<Immeuble> ims = entry.getValue();
                    // Choisir un immeuble représentatif (le premier)
                    Immeuble rep = ims.get(0);
                    // Compter le nombre total d'appartements du quartier via DAO pour éviter lazy issues
                    long totalApps = ims.stream()
                            .mapToLong(im -> appartementDAO.findByImmeuble(im.getId()).size())
                            .sum();
                    String link = request.getContextPath() + "/offres?ville=" + q;
                    return new QuartierInfo(q, rep.getImage(), totalApps, link);
                })
                .sorted((a, b) -> Long.compare(b.getCountAppartements(), a.getCountAppartements()))
                .limit(3)
                .collect(Collectors.toList());

        // Attributs pour la vue
        request.setAttribute("appartements", appartements);
        request.setAttribute("nbAppartements", nbAppartements);
        request.setAttribute("nbImmeubles", nbImmeubles);
        request.setAttribute("nbLocations", nbLocations);
        request.setAttribute("nbUtilisateurs", nbUtilisateurs);
        request.setAttribute("nbQuartiers", quartiersDistincts.size());
        request.setAttribute("topQuartiers", topQuartiers);

        // Forward vers la page vitrine
        request.getRequestDispatcher("/WEB-INF/views/vitrine.jsp").forward(request, response);
    }
}
