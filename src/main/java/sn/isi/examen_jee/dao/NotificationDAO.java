package sn.isi.examen_jee.dao;


import jakarta.persistence.EntityManager;
import sn.isi.examen_jee.util.JpaUtil;
import sn.isi.examen_jee.model.Notification;

import java.util.List;

public class NotificationDAO extends AbstractDAO<Notification> {
    public NotificationDAO() {
        super(Notification.class);
    }

    // Rechercher notifications non lues par utilisateur
    public List<Notification> findUnreadByUser(Long userId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT n FROM Notification n WHERE n.destinataire.id = :id AND n.lu = false", Notification.class)
                    .setParameter("id", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    // Rechercher toutes les notifications par utilisateur
    public List<Notification> findByUser(Long userId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("SELECT n FROM Notification n WHERE n.destinataire.id = :id", Notification.class)
                    .setParameter("id", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}

