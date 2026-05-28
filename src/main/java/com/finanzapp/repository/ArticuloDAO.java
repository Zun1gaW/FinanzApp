package com.finanzapp.repository;

import com.finanzapp.model.Articulo;
import com.finanzapp.model.Categoria;
import com.finanzapp.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

import java.util.List;
import java.util.Optional;

public class ArticuloDAO {

    // ── ARTÍCULOS ─────────────────────────────────────────────────────────────
    /**
     * Lista publicados, paginados, ordenados por fecha descendente. Carga
     * categoria y autor en el mismo query (JOIN FETCH) para evitar N+1.
     */
    public List<Articulo> listarPublicados(int pagina, int porPagina) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Articulo a "
                    + "JOIN FETCH a.categoria "
                    + "JOIN FETCH a.autor "
                    + "WHERE a.publicado = true "
                    + "ORDER BY a.fechaPublicacion DESC",
                    Articulo.class)
                    .setFirstResult((pagina - 1) * porPagina)
                    .setMaxResults(porPagina)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Filtra por categoría slug, paginado.
     */
    public List<Articulo> listarPorCategoria(String categoriaSlug, int pagina, int porPagina) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Articulo a "
                    + "JOIN FETCH a.categoria c "
                    + "JOIN FETCH a.autor "
                    + "WHERE a.publicado = true AND c.slug = :slug "
                    + "ORDER BY a.fechaPublicacion DESC",
                    Articulo.class)
                    .setParameter("slug", categoriaSlug)
                    .setFirstResult((pagina - 1) * porPagina)
                    .setMaxResults(porPagina)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Búsqueda por palabras clave en título o resumen.
     */
    public List<Articulo> buscar(String query, int pagina, int porPagina) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String like = "%" + query.toLowerCase() + "%";
            return em.createQuery(
                    "SELECT a FROM Articulo a "
                    + "JOIN FETCH a.categoria "
                    + "JOIN FETCH a.autor "
                    + "WHERE a.publicado = true "
                    + "AND (LOWER(a.titulo) LIKE :q OR LOWER(a.resumen) LIKE :q) "
                    + "ORDER BY a.fechaPublicacion DESC",
                    Articulo.class)
                    .setParameter("q", like)
                    .setFirstResult((pagina - 1) * porPagina)
                    .setMaxResults(porPagina)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Cuenta total de publicados (para paginación).
     */
    public long contarPublicados(String categoriaSlug) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            if (categoriaSlug == null || categoriaSlug.isBlank()) {
                return em.createQuery(
                        "SELECT COUNT(a) FROM Articulo a WHERE a.publicado = true",
                        Long.class).getSingleResult();
            } else {
                return em.createQuery(
                        "SELECT COUNT(a) FROM Articulo a "
                        + "JOIN a.categoria c "
                        + "WHERE a.publicado = true AND c.slug = :slug",
                        Long.class)
                        .setParameter("slug", categoriaSlug)
                        .getSingleResult();
            }
        } finally {
            em.close();
        }
    }

    /**
     * Busca un artículo por slug (para la página de detalle).
     */
    public Optional<Articulo> buscarPorSlug(String slug) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Articulo a = em.createQuery(
                    "SELECT a FROM Articulo a "
                    + "JOIN FETCH a.categoria "
                    + "JOIN FETCH a.autor "
                    + "WHERE a.slug = :slug AND a.publicado = true",
                    Articulo.class)
                    .setParameter("slug", slug)
                    .getSingleResult();
            return Optional.of(a);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }

    /**
     * Incrementa el contador de visitas.
     */
    public void incrementarVisitas(Long articuloId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createQuery(
                    "UPDATE Articulo a SET a.visitas = a.visitas + 1 WHERE a.id = :id")
                    .setParameter("id", articuloId)
                    .executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
        } finally {
            em.close();
        }
    }

    /**
     * Artículos relacionados (misma categoría, excluye el actual).
     */
    public List<Articulo> relacionados(Long categoriaId, Long excluirId, int limite) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT a FROM Articulo a "
                    + "JOIN FETCH a.categoria "
                    + "JOIN FETCH a.autor "
                    + "WHERE a.publicado = true "
                    + "AND a.categoria.id = :catId AND a.id != :excId "
                    + "ORDER BY a.fechaPublicacion DESC",
                    Articulo.class)
                    .setParameter("catId", categoriaId)
                    .setParameter("excId", excluirId)
                    .setMaxResults(limite)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Guarda o actualiza un artículo.
     */
    public Articulo guardar(Articulo articulo) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            Articulo result;

            if (articulo.getId() == null) {
                em.persist(articulo);
                result = articulo;
            } else {
                result = em.merge(articulo);
            }

            em.getTransaction().commit();

            return result;

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            throw new RuntimeException("Error al guardar artículo", e);

        } finally {
            em.close();
        }
    }

    // ── LECTURAS ──────────────────────────────────────────────────────────────
    /**
     * Verifica si un usuario ya leyó un artículo.
     */
    /*
    public boolean yaLeido(Long articuloId, Long usuarioId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                    "SELECT COUNT(l) FROM Lectura l "
                    + "WHERE l.articulo.id = :aid AND l.usuario.id = :uid",
                    Long.class)
                    .setParameter("aid", articuloId)
                    .setParameter("uid", usuarioId)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }*/

    /**
     * IDs de artículos leídos por un usuario (para marcar en el listado).
     *//*
    public List<Long> idsLeidosPorUsuario(Long usuarioId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT l.articulo.id FROM Lectura l WHERE l.usuario.id = :uid",
                    Long.class)
                    .setParameter("uid", usuarioId)
                    .getResultList();
        } finally {
            em.close();
        }
    }*/

    // ── CATEGORÍAS ────────────────────────────────────────────────────────────
    public List<Categoria> listarCategorias() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT c FROM Categoria c ORDER BY c.nombre",
                    Categoria.class).getResultList();
        } finally {
            em.close();
        }
    }

    public Optional<Categoria> buscarCategoriaPorSlug(String slug) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Categoria c = em.createQuery(
                    "SELECT c FROM Categoria c WHERE c.slug = :slug",
                    Categoria.class)
                    .setParameter("slug", slug)
                    .getSingleResult();
            return Optional.of(c);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
