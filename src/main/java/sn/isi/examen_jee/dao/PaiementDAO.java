package sn.isi.examen_jee.dao;


import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.util.JpaUtil;
import sn.isi.examen_jee.model.Paiement;

import java.util.List;

public class PaiementDAO extends AbstractDAO<Paiement> {
    public PaiementDAO() {
        super(Paiement.class);
    }

    // Rechercher paiements par location
    public List<Paiement> findByLocation(Long locationId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Paiement p WHERE p.location.id = :id", Paiement.class)
                    .setParameter("id", locationId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher paiements par date
    public List<Paiement> findByDate(String date) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Paiement p WHERE p.datePaiement = :date", Paiement.class)
                    .setParameter("date", java.time.LocalDate.parse(date))
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher paiements par locataire (via Location)
    public List<Paiement> findByLocataire(Long locataireId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Paiement p JOIN p.location l WHERE l.locataire.id = :lid",
                    Paiement.class
            ).setParameter("lid", locataireId)
             .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher paiements par gérant (tous les paiements des locations des immeubles du gérant)
    public List<Paiement> findByGerant(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT p FROM Paiement p " +
                            "JOIN p.location l " +
                            "JOIN l.appartement a " +
                            "JOIN a.immeuble im " +
                            "WHERE im.gerant.id = :gid " +
                            "ORDER BY p.datePaiement DESC",
                    Paiement.class
            ).setParameter("gid", gerantId)
             .getResultList();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Paiement u", long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}

