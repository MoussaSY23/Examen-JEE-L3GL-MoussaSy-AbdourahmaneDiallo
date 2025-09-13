package sn.isi.examen_jee.dao;

import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.util.JpaUtil;
import sn.isi.examen_jee.model.Location;
import sn.isi.examen_jee.model.Paiement;

import java.time.LocalDate;
import java.util.List;

public class LocationDAO extends AbstractDAO<Location> {
    public LocationDAO() {
        super(Location.class);
    }
    private  Paiement paiements;

    // Rechercher locations par locataire
    public List<Location> findByLocataire(Long locataireId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT DISTINCT l FROM Location l " +
                            "LEFT JOIN FETCH l.paiements " +
                            "LEFT JOIN FETCH l.appartement a " +
                            "LEFT JOIN FETCH a.immeuble " +
                            "WHERE l.locataire.id = :id",
                    Location.class
            )
                    .setParameter("id", locataireId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Charger une location avec ses paiements (pour éviter LazyInitialization en vue)
    public Location findByIdWithPaiements(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT l FROM Location l " +
                                    "LEFT JOIN FETCH l.paiements " +
                                    "LEFT JOIN FETCH l.appartement a " +
                                    "LEFT JOIN FETCH a.immeuble " +
                                    "WHERE l.id = :id",
                            Location.class
                    )
                    .setParameter("id", id)
                    .getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    // Rechercher locations en cours
    public List<Location> findOngoing() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT l FROM Location l WHERE l.statut = 'EN_COURS'", Location.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher toutes les locations d'un gérant
    public List<Location> findByGerant(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT l FROM Location l " +
                            "JOIN l.appartement a " +
                            "JOIN a.immeuble im " +
                            "WHERE im.gerant.id = :gid",
                    Location.class
            ).setParameter("gid", gerantId)
             .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher locations EN_COURS d'un gérant
    public List<Location> findOngoingByGerant(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT l FROM Location l " +
                            "JOIN l.appartement a " +
                            "JOIN a.immeuble im " +
                            "WHERE im.gerant.id = :gid AND l.statut = 'EN_COURS'",
                    Location.class
            ).setParameter("gid", gerantId)
             .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher locations par appartement
    public List<Location> findByAppartement(Long appartementId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT l FROM Location l WHERE l.appartement.id = :id", Location.class)
                    .setParameter("id", appartementId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher la location EN_COURS d'un appartement (la plus récente)
    public Location findOngoingByAppartement(Long appartementId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT l FROM Location l WHERE l.appartement.id = :id AND l.statut = 'EN_COURS' ORDER BY l.dateDebut DESC",
                            Location.class
                    )
                    .setParameter("id", appartementId)
                    .setMaxResults(1)
                    .getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Location u", long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Location> findActiveByLocataire(Long locataireId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT DISTINCT l FROM Location l " +
                                    "LEFT JOIN FETCH l.paiements " +
                                    "LEFT JOIN FETCH l.appartement a " +
                                    "LEFT JOIN FETCH a.immeuble " +
                                    "WHERE l.locataire.id = :lid AND l.dateFin >= :today",
                            Location.class
                    )
                    .setParameter("lid", locataireId)
                    .setParameter("today", LocalDate.now())
                    .getResultList();
        } finally {
            em.close();
        }
    }




}
