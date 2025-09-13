package sn.isi.examen_jee.dao;



import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.util.JpaUtil;
import sn.isi.examen_jee.model.Utilisateur;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class UtilisateurDAO extends AbstractDAO<Utilisateur> {
    public UtilisateurDAO() {
        super(Utilisateur.class);
    }

    // Méthode spécifique pour rechercher par email
    public Utilisateur findByEmail(String email) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT u FROM Utilisateur u WHERE u.email = :email", Utilisateur.class)
                    .setParameter("email", email)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }
    // Compter tous les utilisateurs
    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Utilisateur u", long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // Lister tous les utilisateurs ayant le rôle GERANT
    public List<Utilisateur> findAllGerants() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT u FROM Utilisateur u WHERE u.role = :role ORDER BY u.nom, u.prenom", Utilisateur.class)
                    .setParameter("role", "GERANT")
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
