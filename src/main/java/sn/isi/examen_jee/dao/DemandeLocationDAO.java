package sn.isi.examen_jee.dao;

import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.model.DemandeLocation;
import sn.isi.examen_jee.util.JpaUtil;

import java.util.List;

public class DemandeLocationDAO extends AbstractDAO<DemandeLocation> {
    public DemandeLocationDAO() {
        super(DemandeLocation.class);
    }

    public List<DemandeLocation> findByLocataire(Long locataireId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT d FROM DemandeLocation d WHERE d.locataire.id = :id AND (d.statut IS NULL OR d.statut <> 'ANNULEE')", DemandeLocation.class)
                    .setParameter("id", locataireId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<DemandeLocation> findPending() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT d FROM DemandeLocation d WHERE d.statut = 'EN_ATTENTE'", DemandeLocation.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public DemandeLocation findByIdAndLocataire(Long demandeId, Long locataireId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT d FROM DemandeLocation d WHERE d.id = :did AND d.locataire.id = :lid",
                    DemandeLocation.class
            ).setParameter("did", demandeId)
             .setParameter("lid", locataireId)
             .getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    public List<DemandeLocation> findByGerant(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT d FROM DemandeLocation d " +
                                    "WHERE d.appartement.immeuble.gerant.id = :gerantId " +
                                    "ORDER BY d.dateDemande DESC",
                            DemandeLocation.class
                    ).setParameter("gerantId", gerantId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

}
