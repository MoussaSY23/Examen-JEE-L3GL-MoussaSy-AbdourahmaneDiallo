package sn.isi.examen_jee.servlet.auth;



import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.mindrot.jbcrypt.BCrypt;
import sn.isi.examen_jee.model.Utilisateur;
import sn.isi.examen_jee.Repository.UtilisateurRepository;

import java.io.IOException;
import java.io.File;
import java.nio.file.Paths;

@WebServlet("/register")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 10 * 1024 * 1024, // 10MB
        maxRequestSize = 20 * 1024 * 1024 // 20MB
)
public class RegisterServlet extends HttpServlet {

    private UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String role = req.getParameter("role"); // Ex : LOCATAIRE ou GERANT

        // Vérifications basiques
        if(nom.isEmpty() || prenom.isEmpty() || email.isEmpty() || password.isEmpty() || confirmPassword.isEmpty()) {
            req.setAttribute("error", "Veuillez remplir tous les champs !");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        if(!password.equals(confirmPassword)) {
            req.setAttribute("error", "Les mots de passe ne correspondent pas !");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        if(utilisateurRepository.findByEmail(email) != null) {
            req.setAttribute("error", "Un utilisateur avec cet email existe déjà !");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        // Hachage du mot de passe
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        // Gestion upload photo de profil (optionnelle)
        Part photoPart = null;
        String photoFileName = null;
        try {
            photoPart = req.getPart("photo");
        } catch (Exception ignored) {}

        if (photoPart != null && photoPart.getSize() > 0) {
            String contentType = photoPart.getContentType();
            if (contentType == null || !contentType.toLowerCase().startsWith("image/")) {
                req.setAttribute("error", "La photo de profil doit être une image (jpg, png, gif, webp).");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }
            String submitted = photoPart.getSubmittedFileName();
            String safeName = submitted != null ? Paths.get(submitted).getFileName().toString() : "photo";
            String lower = safeName.toLowerCase();
            if (!(lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".png") || lower.endsWith(".gif") || lower.endsWith(".webp"))) {
                req.setAttribute("error", "Extension d'image non supportée pour la photo.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }
            photoFileName = System.currentTimeMillis() + "_" + safeName;
            String uploadPath = getServletContext().getRealPath("")
                    + File.separator + "uploads"
                    + File.separator + "profiles";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            try {
                photoPart.write(uploadPath + File.separator + photoFileName);
            } catch (Exception e) {
                req.setAttribute("error", "Erreur lors de l'enregistrement de la photo de profil.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }
        }

        // Création de l'utilisateur
        Utilisateur user = new Utilisateur();
        user.setNom(nom);
        user.setPrenom(prenom);
        user.setEmail(email);
        user.setMotDePasse(hashedPassword);
        user.setRole(role);
        if (photoFileName != null) {
            user.setImageProfil(photoFileName);
        }

        utilisateurRepository.add(user);

        // Redirection vers la page de connexion
        resp.sendRedirect(req.getContextPath() + "/login");
    }
}

