package sn.isi.examen_jee.servlet.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;
import sn.isi.examen_jee.model.Utilisateur;
import sn.isi.examen_jee.Repository.UtilisateurRepository;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if(email == null || email.isEmpty() || password == null || password.isEmpty()) {
            req.setAttribute("error", "Veuillez remplir tous les champs !");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        Utilisateur user = utilisateurRepository.findByEmail(email);

        if(user == null) {
            req.setAttribute("error", "Utilisateur non trouvé !");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        String stored = user.getMotDePasse();
        boolean isBcrypt = stored != null && (stored.startsWith("$2a$") || stored.startsWith("$2b$") || stored.startsWith("$2y$"));

        if (isBcrypt) {
            // Chemin normal: vérifier le hash BCrypt
            if(!BCrypt.checkpw(password, stored)) {
                req.setAttribute("error", "Mot de passe incorrect !");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                return;
            }
        } else {
            // Rétrocompatibilité: mot de passe stocké en clair ou autre format
            if (stored != null && password.equals(stored)) {
                // Migrer: re-hasher en BCrypt et sauvegarder
                String migrated = BCrypt.hashpw(password, BCrypt.gensalt());
                user.setMotDePasse(migrated);
                utilisateurRepository.update(user);
            } else {
                req.setAttribute("error", "Mot de passe incorrect !");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                return;
            }
        }

        HttpSession session = req.getSession();
        session.setAttribute("user", user);

        // Redirection selon rôle
        switch(user.getRole()) {
            case "ADMIN":
                resp.sendRedirect(req.getContextPath() + "/admin/admin-dashboard");
                break;
            case "GERANT":
                resp.sendRedirect(req.getContextPath() + "/gerant/gerant-dashboard");
                break;
            case "LOCATAIRE":
                resp.sendRedirect(req.getContextPath() + "/locataire/locataire-dashboard");
                break;
            default:
                req.setAttribute("error", "Rôle non reconnu !");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }
}
