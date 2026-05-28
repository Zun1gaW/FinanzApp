package com.finanzapp.util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Singleton que gestiona el EntityManagerFactory de JPA.
 *
 * Uso en DAOs: EntityManager em = JPAUtil.getEntityManager(); try { ... }
 * finally { em.close(); }
 */
public class JPAUtil {

    private static final Logger log = LoggerFactory.getLogger(JPAUtil.class);
    private static final String PERSISTENCE_UNIT = "finanzappPU";
    private static EntityManagerFactory emf;

    // Constructor privado
    private JPAUtil() {
    }

    /**
     * Inicializa el EntityManagerFactory. Llamado una sola vez por
     * AppStartupListener al arrancar Tomcat.
     */
    public static synchronized void init() {
        if (emf == null || !emf.isOpen()) {
            log.info("Inicializando EntityManagerFactory para '{}'", PERSISTENCE_UNIT);
            emf = Persistence.createEntityManagerFactory(PERSISTENCE_UNIT);
            log.info("EntityManagerFactory listo.");
        }
    }

    /**
     * Devuelve un EntityManager nuevo. Recordar siempre cerrarlo (em.close())
     * en un bloque finally.
     */
    public static EntityManager getEntityManager() {
        if (emf == null || !emf.isOpen()) {
            throw new IllegalStateException(
                    "EntityManagerFactory no inicializado. "
                    + "Asegúrate de que AppStartupListener.contextInitialized() fue llamado."
            );
        }
        return emf.createEntityManager();
    }

    /**
     * Cierra el EntityManagerFactory. Llamado por AppStartupListener al apagar
     * Tomcat.
     */
    public static synchronized void shutdown() {
        if (emf != null && emf.isOpen()) {
            log.info("Cerrando EntityManagerFactory...");
            emf.close();
        }
    }
}
