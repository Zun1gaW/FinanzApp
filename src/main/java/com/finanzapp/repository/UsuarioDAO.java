package com.finanzapp.repository;

import com.finanzapp.model.Usuario;
import com.finanzapp.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Optional;

/**
 * DAO para la entidad Usuario. Cada método abre y cierra su propio
 * EntityManager. Las transacciones de escritura se manejan aquí.
 */
public class UsuarioDAO {

    private static final Logger log = LoggerFactory.getLogger(UsuarioDAO.class);

    /**
     * Guarda un usuario nuevo en la BD y devuelve la entidad con el ID
     * asignado.
     */
    public Usuario guardar(Usuario usuario) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(usuario);
            em.getTransaction().commit();
            log.info("Usuario guardado: {}", usuario.getEmail());
            return usuario;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            log.error("Error al guardar usuario: {}", e.getMessage());
            throw new RuntimeException("No se pudo guardar el usuario", e);
        } finally {
            em.close();
        }
    }

    /**
     * Actualiza un usuario existente.
     */
    public Usuario actualizar(Usuario usuario) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Usuario actualizado = em.merge(usuario);
            em.getTransaction().commit();
            return actualizado;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("No se pudo actualizar el usuario", e);
        } finally {
            em.close();
        }
    }

    /**
     * Busca un usuario por su ID.
     */
    public Optional<Usuario> buscarPorId(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Usuario u = em.find(Usuario.class, id);
            return Optional.ofNullable(u);
        } finally {
            em.close();
        }
    }

    /**
     * Busca un usuario por email. Retorna Optional vacío si no existe.
     */
    public Optional<Usuario> buscarPorEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Usuario u = em.createQuery(
                    "SELECT u FROM Usuario u WHERE u.email = :email AND u.activo = true",
                    Usuario.class)
                    .setParameter("email", email.toLowerCase().trim())
                    .getSingleResult();
            return Optional.of(u);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }

    /**
     * Verifica si ya existe un usuario con ese email.
     */
    public boolean existePorEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(u) FROM Usuario u WHERE u.email = :email",
                    Long.class)
                    .setParameter("email", email.toLowerCase().trim())
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

    /**
     * Verifica si ya existe ese apodo.
     */
    public boolean existePorApodo(String apodo) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(u) FROM Usuario u WHERE u.apodo = :apodo",
                    Long.class)
                    .setParameter("apodo", apodo.trim())
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }
}
