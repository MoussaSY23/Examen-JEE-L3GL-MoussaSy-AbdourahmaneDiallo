package sn.isi.examen_jee.servlet.immeuble;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.Immeuble;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.nio.file.Paths;

@WebServlet("/admin/immeubles")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 10 * 1024 * 1024, // 10MB
        maxRequestSize = 20 * 1024 * 1024 // 20MB
)
public class ImmeubleServlet extends HttpServlet {
    private ImmeubleDAO immeubleDAO;
    private UtilisateurDAO utilisateurDAO;

    @Override
    public void init() {
        immeubleDAO = new ImmeubleDAO();
        utilisateurDAO = new UtilisateurDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new": // Formulaire ajout
                // Charger la liste des gérants pour le select
                List<Utilisateur> gerantsNew = utilisateurDAO.findAllGerants();
                req.setAttribute("gerants", gerantsNew);
                req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                break;

            case "edit": // Formulaire édition
                try {
                    Long id = Long.parseLong(req.getParameter("id"));
                    Immeuble immeuble = immeubleDAO.findById(id);
                    if (immeuble == null) {
                        resp.sendRedirect(req.getContextPath() + "/admin/immeubles?error=Immeuble%20introuvable");
                        return;
                    }
                    req.setAttribute("immeuble", immeuble);
                    // Charger la liste des gérants pour pré-sélection
                    List<Utilisateur> gerantsEdit = utilisateurDAO.findAllGerants();
                    req.setAttribute("gerants", gerantsEdit);
                    req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                } catch (NumberFormatException e) {
                    resp.sendRedirect(req.getContextPath() + "/admin/immeubles?error=Identifiant%20invalide");
                }
                break;

            case "details": // Page de détails
                try {
                    Long detailId = Long.parseLong(req.getParameter("id"));
                    Immeuble immeubleDetails = immeubleDAO.findByIdWithAppartements(detailId);
                    if (immeubleDetails == null) {
                        resp.sendRedirect(req.getContextPath() + "/admin/immeubles?error=Immeuble%20introuvable");
                        return;
                    }
                    req.setAttribute("immeuble", immeubleDetails);
                    req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-details.jsp").forward(req, resp);
                } catch (NumberFormatException e) {
                    resp.sendRedirect(req.getContextPath() + "/admin/immeubles?error=Identifiant%20invalide");
                }
                break;


            case "delete": // Suppression
                Long deleteId = Long.parseLong(req.getParameter("id"));
                immeubleDAO.delete(deleteId);
                resp.sendRedirect(req.getContextPath() + "/admin/immeubles");
                break;

            default: // Liste
                List<Immeuble> immeubles = immeubleDAO.findAllWithAppartements();
                req.setAttribute("immeubles", immeubles);
                req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeubles.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = req.getParameter("id") != null && !req.getParameter("id").isEmpty()
                ? Long.parseLong(req.getParameter("id"))
                : null;

        String nom = req.getParameter("nom");
        String adresse = req.getParameter("adresse");
        String description = req.getParameter("description");
        String gerantIdParam = req.getParameter("gerantId");

        // Gestion de l’image uploadée
        Part imagePart = req.getPart("image");
        String imageFileName = null;

        if (imagePart != null && imagePart.getSize() > 0) {
            // Validation type MIME basique
            String contentType = imagePart.getContentType();
            if (contentType == null || !contentType.toLowerCase().startsWith("image/")) {
                req.setAttribute("error", "Le fichier doit être une image (jpg, png, gif, webp)...");
                req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                return;
            }

            // Nettoyage du nom de fichier (éviter chemins)
            String submitted = imagePart.getSubmittedFileName();
            String safeName = submitted != null ? Paths.get(submitted).getFileName().toString() : "image";

            // Optionnel: whitelist d'extensions
            String lower = safeName.toLowerCase();
            if (!(lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".png") || lower.endsWith(".gif") || lower.endsWith(".webp"))) {
                req.setAttribute("error", "Extension d'image non supportée. Utilisez jpg, png, gif ou webp.");
                req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                return;
            }

            imageFileName = System.currentTimeMillis() + "_" + safeName;

            // Dossier uploads/immeubles dans webapp
            String uploadPath = getServletContext().getRealPath("")
                    + File.separator + "uploads"
                    + File.separator + "immeubles";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            imagePart.write(uploadPath + File.separator + imageFileName);
        }

        Immeuble immeuble = (id != null) ? immeubleDAO.findById(id) : new Immeuble();
        immeuble.setNom(nom);
        immeuble.setAdresse(adresse);
        immeuble.setDescription(description);

        // Si nouvelle image, on l’associe (on stocke uniquement le nom de fichier)
        if (imageFileName != null) {
            immeuble.setImage(imageFileName);
        }

        // Association du gérant
        if (gerantIdParam != null && !gerantIdParam.isEmpty()) {
            try {
                Long gerantId = Long.parseLong(gerantIdParam);
                Utilisateur gerant = utilisateurDAO.findById(gerantId);
                if (gerant != null) {
                    immeuble.setGerant(gerant);
                } else {
                    req.setAttribute("error", "Gérant sélectionné introuvable");
                    // Recharger les gérants pour réafficher le formulaire correctement
                    req.setAttribute("gerants", utilisateurDAO.findAllGerants());
                    req.setAttribute("immeuble", immeuble);
                    req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                    return;
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "Identifiant du gérant invalide");
                req.setAttribute("gerants", utilisateurDAO.findAllGerants());
                req.setAttribute("immeuble", immeuble);
                req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeuble-form.jsp").forward(req, resp);
                return;
            }
        } else {
            // Si non fourni, on supprime l'association
            immeuble.setGerant(null);
        }

        if (id == null) {
            immeubleDAO.save(immeuble);
        } else {
            immeubleDAO.update(immeuble);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/immeubles");
    }
}
