package com.finanzapp.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Listener que se ejecuta cuando Tomcat arranca la aplicación.
 *
 *
 * Al apagar: 1. JPAUtil cierra el EntityManagerFactory y el pool de conexiones
 */
@WebListener
public class AppStartupListener implements ServletContextListener {

    private static final Logger log = LoggerFactory.getLogger(AppStartupListener.class);

    // Configuración de la base de datos
    // En producción estos valores vendrían de variables de entorno o JNDI
    private static final String DB_URL = "jdbc:mysql://localhost:3306/finanzapp_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        log.info("========================================");
        log.info("  FinanzApp arrancando...");
        log.info("========================================");

        try {

            log.info("Inicializando JPA...");
            JPAUtil.init();

            log.info("========================================");
            log.info("  FinanzApp listo en Tomcat.");
            log.info("========================================");

        } catch (Exception e) {
            log.error("Error crítico al inicializar FinanzApp: {}", e.getMessage(), e);

            throw new RuntimeException("No se pudo inicializar FinanzApp", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        log.info("FinanzApp apagándose...");
        JPAUtil.shutdown();
        log.info("FinanzApp detenido correctamente.");
    }
}
