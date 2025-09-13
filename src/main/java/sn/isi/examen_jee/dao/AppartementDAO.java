package sn.isi.examen_jee.dao;



import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.util.JpaUtil;
import sn.isi.examen_jee.model.Appartement;

import java.util.List;

public class AppartementDAO extends AbstractDAO<Appartement> {
    public AppartementDAO() {
        super(Appartement.class);
    }

    // Rechercher appartements libres
    public List<Appartement> findAvailable() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Appartement a LEFT JOIN FETCH a.immeuble WHERE a.statut = 'LIBRE'",
                    Appartement.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher appartements par immeuble
    public List<Appartement> findByImmeuble(Long immeubleId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Appartement a WHERE a.immeuble.id = :id", Appartement.class)
                    .setParameter("id", immeubleId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Appartement findByIdWithImmeuble(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Appartement a LEFT JOIN FETCH a.immeuble WHERE a.id = :id",
                    Appartement.class
            ).setParameter("id", id).getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }


    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Appartement u", long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    // Rechercher appartements par gérant
    public List<Appartement> findByGerant(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT a FROM Appartement a " +
                                    "JOIN a.immeuble i " +
                                    "WHERE i.gerant.id = :gerantId",
                            Appartement.class)
                    .setParameter("gerantId", gerantId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}

