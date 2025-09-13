package sn.isi.examen_jee.servlet.Utilisateur;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/utilisateurs")
public class UtilisateurServlet extends HttpServlet {
    private UtilisateurDAO utilisateurDAO;

    @Override
    public void init() {
        utilisateurDAO = new UtilisateurDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.getRequestDispatcher("/WEB-INF/views/admin/utilisateurs/utilisateur-form.jsp").forward(req, resp);
                break;
            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                Utilisateur u = utilisateurDAO.findById(id);
                req.setAttribute("utilisateur", u);
                req.getRequestDispatcher("/WEB-INF/views/admin/utilisateurs/utilisateur-form.jsp").forward(req, resp);
                break;
            case "delete":
                Long userId = Long.parseLong(req.getParameter("id"));
                utilisateurDAO.delete(userId);
                resp.sendRedirect(req.getContextPath() + "/admin/utilisateurs");
                break;
            default: // liste
                List<Utilisateur> utilisateurs = utilisateurDAO.findAll();
                req.setAttribute("utilisateurs", utilisateurs);
                req.getRequestDispatcher("/WEB-INF/views/admin/utilisateurs/utilisateurs.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = req.getParameter("id") != null && !req.getParameter("id").isEmpty()
                ? Long.parseLong(req.getParameter("id"))
                : null;

        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role");

        Utilisateur u = (id != null) ? utilisateurDAO.findById(id) : new Utilisateur();
        u.setNom(nom);
        u.setPrenom(prenom);
        u.setEmail(email);
        if (password != null && !password.isEmpty()) {
            u.setMotDePasse(password); // ⚠️ à remplacer par hashage plus tard
        }
        u.setRole(role);

        if (id == null) {
            utilisateurDAO.save(u);
        } else {
            utilisateurDAO.update(u);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/utilisateurs");
    }
}

