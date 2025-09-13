package sn.isi.examen_jee.util;


import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtil {
    private static final String PERSISTENCE_UNIT_NAME = "default";
    private static EntityManagerFactory emf;

    // Initialisation de l'EntityManagerFactory
    static {
        try {
            emf = Persistence.createEntityManagerFactory(PERSISTENCE_UNIT_NAME);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ExceptionInInitializerError("Erreur d'initialisation de JPA : " + e);
        }
    }

    // Fournit un EntityManager
    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    // Ferme l'EntityManagerFactory (à appeler lors de l’arrêt de l’app)
    public static void close() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }
}
