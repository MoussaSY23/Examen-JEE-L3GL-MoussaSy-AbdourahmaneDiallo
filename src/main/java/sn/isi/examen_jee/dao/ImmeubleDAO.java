package sn.isi.examen_jee.dao;


import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.model.Immeuble;
import sn.isi.examen_jee.util.JpaUtil;

import java.util.List;

public class ImmeubleDAO extends AbstractDAO<Immeuble> {
    public ImmeubleDAO() {
        super(Immeuble.class);
    }

    // Exemple : rechercher immeuble par nom
    public Immeuble findByName(String nom) {
        var em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT i FROM Immeuble i WHERE i.nom = :nom", Immeuble.class)
                    .setParameter("nom", nom)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(u) FROM Immeuble u", long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Immeuble> findAllWithAppartements() {
        var em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT DISTINCT i FROM Immeuble i LEFT JOIN FETCH i.appartements",
                    Immeuble.class
            ).getResultList();
        } finally {
            em.close();
        }
    }

    public Immeuble findByIdWithAppartements(Long id) {
        var em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT i FROM Immeuble i LEFT JOIN FETCH i.appartements WHERE i.id = :id",
                            Immeuble.class
                    )
                    .setParameter("id", id)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }

    public List<Immeuble> findByGerantWithAppartements(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT DISTINCT i FROM Immeuble i LEFT JOIN FETCH i.appartements WHERE i.gerant.id = :id",
                            Immeuble.class
                    ).setParameter("id", gerantId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Immeuble> findByGerantId(Long gerantId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT i FROM Immeuble i WHERE i.gerant.id = :gerantId", Immeuble.class)
                    .setParameter("gerantId", gerantId)
                    .getResultList();
        } finally {
            em.close();
        }
    }




}

