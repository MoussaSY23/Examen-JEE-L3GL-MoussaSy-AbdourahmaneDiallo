package sn.isi.examen_jee.Repository;


import sn.isi.examen_jee.dao.NotificationDAO;
import sn.isi.examen_jee.model.Notification;

import java.util.List;

public class NotificationRepository {
    private NotificationDAO notificationDAO = new NotificationDAO();

    public void add(Notification n) {
        notificationDAO.save(n);
    }

    public void update(Notification n) {
        notificationDAO.update(n);
    }

    public void delete(Long id) {
        notificationDAO.delete(id);
    }

    public Notification findById(Long id) {
        return notificationDAO.findById(id);
    }

    public List<Notification> findAll() {
        return notificationDAO.findAll();
    }

    public List<Notification> findUnreadByUser(Long userId) {
        return notificationDAO.findUnreadByUser(userId);
    }

    public List<Notification> findByUser(Long userId) {
        return notificationDAO.findByUser(userId);
    }
}

