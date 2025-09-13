package sn.isi.examen_jee.servlet.appartement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.model.Appartement;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/offres")
public class OffresServlet extends HttpServlet {
    private AppartementDAO appartementDAO;

    @Override
    public void init() {
        appartementDAO = new AppartementDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String q = req.getParameter("q");
        String minLoyerParam = req.getParameter("minLoyer");
        String maxLoyerParam = req.getParameter("maxLoyer");
        String minSurfaceParam = req.getParameter("minSurface");
        String ville = req.getParameter("ville");

        Double minLoyer = parseDouble(minLoyerParam);
        Double maxLoyer = parseDouble(maxLoyerParam);
        Double minSurface = parseDouble(minSurfaceParam);

        List<Appartement> disponibles = appartementDAO.findAvailable();

        // Texte libre (q)
        if (q != null && !q.isBlank()) {
            String query = q.toLowerCase();
            disponibles = disponibles.stream().filter(a -> {
                String adresse = a.getImmeuble() != null ? a.getImmeuble().getAdresse() : null;
                String numero = a.getNumero();
                String surface = String.valueOf(a.getSuperficie());
                return (numero != null && numero.toLowerCase().contains(query))
                        || (adresse != null && adresse.toLowerCase().contains(query))
                        || (surface != null && surface.toLowerCase().contains(query));
            }).collect(Collectors.toList());
        }

        // Loyer min
        if (minLoyer != null) {
            disponibles = disponibles.stream()
                    .filter(a -> a.getLoyer() >= minLoyer)
                    .collect(Collectors.toList());
        }

        // Loyer max
        if (maxLoyer != null) {
            disponibles = disponibles.stream()
                    .filter(a -> a.getLoyer() <= maxLoyer)
                    .collect(Collectors.toList());
        }

        // Surface min
        if (minSurface != null) {
            disponibles = disponibles.stream()
                    .filter(a -> a.getSuperficie() >= minSurface)
                    .collect(Collectors.toList());
        }

        // Ville (via adresse de l'immeuble)
        if (ville != null && !ville.isBlank()) {
            String v = ville.toLowerCase();
            disponibles = disponibles.stream()
                    .filter(a -> {
                        String adresse = a.getImmeuble() != null ? a.getImmeuble().getAdresse() : null;
                        return adresse != null && adresse.toLowerCase().contains(v);
                    })
                    .collect(Collectors.toList());
        }

        // Repasser les valeurs au formulaire
        req.setAttribute("q", q);
        req.setAttribute("minLoyer", minLoyerParam);
        req.setAttribute("maxLoyer", maxLoyerParam);
        req.setAttribute("minSurface", minSurfaceParam);
        req.setAttribute("ville", ville);

        req.setAttribute("offres", disponibles);
        req.getRequestDispatcher("/WEB-INF/views/locataire/offres.jsp").forward(req, resp);
    }

    private Double parseDouble(String s) {
        try {
            if (s == null || s.isBlank()) return null;
            return Double.parseDouble(s);
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
