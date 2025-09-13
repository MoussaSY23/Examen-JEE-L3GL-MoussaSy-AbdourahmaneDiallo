package sn.isi.examen_jee.Repository;



import sn.isi.examen_jee.dao.UtilisateurDAO;
import sn.isi.examen_jee.model.Utilisateur;

import java.util.List;

public class UtilisateurRepository {
    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();

    public void add(Utilisateur u) {
        // Exemple : ici tu peux hasher le mot de passe avant save
        utilisateurDAO.save(u);
    }

    public void update(Utilisateur u) {
        utilisateurDAO.update(u);
    }

    public void delete(Long id) {
        utilisateurDAO.delete(id);
    }

    public Utilisateur findById(Long id) {
        return utilisateurDAO.findById(id);
    }

    public List<Utilisateur> findAll() {
        return utilisateurDAO.findAll();
    }

    public Utilisateur findByEmail(String email) {
        return utilisateurDAO.findByEmail(email);
    }
}

