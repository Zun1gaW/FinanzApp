package com.finanzapp.repository;

import com.finanzapp.model.FinScoreHistorial;
import com.finanzapp.util.JPAUtil;
import jakarta.persistence.EntityManager;

import java.util.List;

public class FinScoreDAO {

    /**
     * Guarda un nuevo registro de cambio en el historial.
     */
    public FinScoreHistorial guardar(FinScoreHistorial historial) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(historial);
            em.getTransaction().commit();
            return historial;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("No se pudo guardar el historial de FinScore", e);
        } finally {
            em.close();
        }
    }

    /**
     * Devuelve el puntaje actual del usuario (el último registro). Si no tiene
     * historial, devuelve 500 como puntaje base.
     */
    public int obtenerPuntajeActual(Long usuarioId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            List<Integer> result = em.createQuery(
                    "SELECT f.puntaje FROM FinScoreHistorial f "
                    + "WHERE f.usuario.id = :uid ORDER BY f.fecha DESC",
                    Integer.class)
                    .setParameter("uid", usuarioId)
                    .setMaxResults(1)
                    .getResultList();
            return result.isEmpty() ? 500 : result.get(0);
        } finally {
            em.close();
        }
    }

    /**
     * Devuelve el historial de los últimos N cambios del usuario, ordenados del
     * más reciente al más antiguo.
     */
    public List<FinScoreHistorial> obtenerHistorial(Long usuarioId, int limite) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT f FROM FinScoreHistorial f "
                    + "WHERE f.usuario.id = :uid ORDER BY f.fecha DESC",
                    FinScoreHistorial.class)
                    .setParameter("uid", usuarioId)
                    .setMaxResults(limite)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Devuelve los puntajes de los últimos 30 días para la gráfica del
     * dashboard. Devuelve pares [fecha, puntaje] como Object[].
     */
    public List<FinScoreHistorial> obtenerHistorial30Dias(Long usuarioId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                    "SELECT f FROM FinScoreHistorial f "
                    + "WHERE f.usuario.id = :uid "
                    + "AND f.fecha >= CURRENT_TIMESTAMP - 30 DAY "
                    + "ORDER BY f.fecha ASC",
                    FinScoreHistorial.class)
                    .setParameter("uid", usuarioId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
