package sn.isi.examen_jee.servlet.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.io.File;
import java.nio.file.Paths;

@WebServlet("/profil")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 10 * 1024 * 1024, // 10MB
        maxRequestSize = 20 * 1024 * 1024 // 20MB
)
public class ProfilServlet extends HttpServlet {

    private UtilisateurDAO utilisateurDAO;

    @Override
    public void init() {
        utilisateurDAO = new UtilisateurDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Récupérer l'utilisateur connecté
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Rafraîchir les données de l'utilisateur depuis la base
        Utilisateur currentUser = utilisateurDAO.findById(user.getId());
        req.setAttribute("user", currentUser);
        req.getRequestDispatcher("/WEB-INF/views/profil.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Récupérer l'utilisateur connecté
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Récupérer les champs du formulaire
        String prenom = req.getParameter("prenom");
        String nom = req.getParameter("nom");
        String email = req.getParameter("email");
        String telephone = req.getParameter("telephone");

        // Mettre à jour (texte)
        user.setPrenom(prenom);
        user.setNom(nom);
        user.setEmail(email);
        if (telephone != null) user.setTelephone(telephone);

        // Gestion upload de la photo (optionnelle)
        Part imagePart = null;
        try { imagePart = req.getPart("imageProfil"); } catch (Exception ignored) {}
        if (imagePart != null && imagePart.getSize() > 0) {
            String contentType = imagePart.getContentType();
            if (contentType == null || !contentType.toLowerCase().startsWith("image/")) {
                req.setAttribute("user", user);
                req.setAttribute("error", "La photo de profil doit être une image (jpg, png, gif, webp).");
                req.getRequestDispatcher("/WEB-INF/views/profil.jsp").forward(req, resp);
                return;
            }
            String submitted = imagePart.getSubmittedFileName();
            String safeName = submitted != null ? Paths.get(submitted).getFileName().toString() : "photo";
            String lower = safeName.toLowerCase();
            if (!(lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".png") || lower.endsWith(".gif") || lower.endsWith(".webp"))) {
                req.setAttribute("user", user);
                req.setAttribute("error", "Extension d'image non supportée pour la photo.");
                req.getRequestDispatcher("/WEB-INF/views/profil.jsp").forward(req, resp);
                return;
            }
            String fileName = System.currentTimeMillis() + "_" + safeName;
            String uploadPath = getServletContext().getRealPath("")
                    + File.separator + "uploads"
                    + File.separator + "profiles";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            try {
                imagePart.write(uploadPath + File.separator + fileName);
                user.setImageProfil(fileName);
            } catch (Exception e) {
                req.setAttribute("user", user);
                req.setAttribute("error", "Erreur lors de l'enregistrement de la photo de profil.");
                req.getRequestDispatcher("/WEB-INF/views/profil.jsp").forward(req, resp);
                return;
            }
        }

        utilisateurDAO.update(user);

        // Mettre à jour la session
        req.getSession().setAttribute("user", user);

        resp.sendRedirect(req.getContextPath() + "/profil?success=true");
    }
}

