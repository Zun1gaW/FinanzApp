package com.finanzapp.service;

import com.finanzapp.model.FinScoreHistorial;
import com.finanzapp.model.Usuario;
import com.finanzapp.repository.FinScoreDAO;

import java.util.List;

/**
 * Motor del FinScore — el corazón de la gamificación.
 *
 * Responsabilidades: - Aplicar cambios al FinScore respetando límites (300–850)
 * - Registrar cada cambio en el historial con razón y categoría - Proveer el
 * puntaje actual y el historial al dashboard
 */
public class FinScoreService {

    // Límites absolutos del puntaje
    public static final int MIN_SCORE = 300;
    public static final int MAX_SCORE = 850;

    // Límite de puntos ganables por día (anti-trampa)
    public static final int MAX_GANADOS_POR_DIA = 50;

    // ── Puntos por acción ─────────────────────────────────────────────────────
    public static final int PUNTOS_PAGO_TIEMPO = +20;
    public static final int PUNTOS_META_AHORRO = +18;
    public static final int PUNTOS_RETO_COMPLETADO = +15;
    public static final int PUNTOS_CREAR_PRESUPUESTO = +12;
    public static final int PUNTOS_LEER_ARTICULO = +10;
    public static final int PUNTOS_EVALUACION = +8;
    public static final int PUNTOS_RACHA_7DIAS = +10;

    public static final int PUNTOS_PAGO_TARDIO = -25;
    public static final int PUNTOS_GASTO_EXCESIVO = -20;
    public static final int PUNTOS_DEUDA_MULTIPLE = -15;
    public static final int PUNTOS_IGNORAR_ALERTAS = -10;
    public static final int PUNTOS_SIN_PAGO_3MESES = -30;

    private final FinScoreDAO finScoreDAO;

    public FinScoreService() {
        this.finScoreDAO = new FinScoreDAO();
    }

    public FinScoreService(FinScoreDAO finScoreDAO) {
        this.finScoreDAO = finScoreDAO;
    }

    // ─────────────────────────────────────────────────────────────────────────
    // API PÚBLICA
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Devuelve el FinScore actual del usuario.
     */
    public int obtenerPuntajeActual(Long usuarioId) {
        return finScoreDAO.obtenerPuntajeActual(usuarioId);
    }

    /**
     * Devuelve el nivel textual según el puntaje.
     */
    public String obtenerNivel(int puntaje) {
        if (puntaje >= 750) {
            return "Excelente";
        }
        if (puntaje >= 650) {
            return "Bueno";
        }
        if (puntaje >= 500) {
            return "Regular";
        }
        return "En riesgo";
    }

    /**
     * Devuelve el color CSS del nivel para usar en la vista.
     */
    public String obtenerColorNivel(int puntaje) {
        if (puntaje >= 750) {
            return "success";   // Bootstrap verde
        }
        if (puntaje >= 650) {
            return "success";
        }
        if (puntaje >= 500) {
            return "warning";   // Bootstrap naranja
        }
        return "danger";                         // Bootstrap rojo
    }

    /**
     * Devuelve el historial de los últimos 10 cambios.
     */
    public List<FinScoreHistorial> obtenerHistorialReciente(Long usuarioId) {
        return finScoreDAO.obtenerHistorial(usuarioId, 10);
    }

    /**
     * Devuelve datos de los últimos 30 días para la gráfica sparkline.
     */
    public List<FinScoreHistorial> obtenerHistorial30Dias(Long usuarioId) {
        return finScoreDAO.obtenerHistorial30Dias(usuarioId);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // MÉTODOS DE ACCIÓN — cada uno aplica el delta correspondiente
    // ─────────────────────────────────────────────────────────────────────────
    public FinScoreHistorial registrarPagoATiempo(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_PAGO_TIEMPO,
                "pago", "Pago de crédito realizado a tiempo");
    }

    public FinScoreHistorial registrarPagoTardio(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_PAGO_TARDIO,
                "pago", "Pago de crédito con retraso");
    }

    public FinScoreHistorial registrarMetaAhorro(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_META_AHORRO,
                "ahorro", "Meta de ahorro mensual alcanzada");
    }

    public FinScoreHistorial registrarCrearPresupuesto(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_CREAR_PRESUPUESTO,
                "planificacion", "Presupuesto mensual creado");
    }

    public FinScoreHistorial registrarLecturaArticulo(Usuario usuario, String tituloArticulo) {
        return aplicarDelta(usuario, PUNTOS_LEER_ARTICULO,
                "educacion", "Artículo leído: " + tituloArticulo);
    }

    public FinScoreHistorial registrarRetoCompletado(Usuario usuario, String nombreReto) {
        return aplicarDelta(usuario, PUNTOS_RETO_COMPLETADO,
                "engagement", "Reto completado: " + nombreReto);
    }

    public FinScoreHistorial registrarEvaluacionCompletada(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_EVALUACION,
                "diagnostico", "Evaluación de salud financiera completada");
    }

    public FinScoreHistorial registrarGastoExcesivo(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_GASTO_EXCESIVO,
                "deuda", "Gastos superaron el 100% del ingreso simulado");
    }

    public FinScoreHistorial registrarSinPago3Meses(Usuario usuario) {
        return aplicarDelta(usuario, PUNTOS_SIN_PAGO_3MESES,
                "pago", "Sin pagos por 3 meses consecutivos");
    }

    /**
     * Método genérico para registrar cualquier cambio. Útil para el onboarding
     * (score inicial) y casos especiales.
     */
    public FinScoreHistorial registrarCambio(Usuario usuario, int nuevoPuntaje,
            int delta, String categoria,
            String descripcion) {
        int puntajeClamp = Math.max(MIN_SCORE, Math.min(MAX_SCORE, nuevoPuntaje));
        FinScoreHistorial historial = new FinScoreHistorial(
                usuario, puntajeClamp, delta, categoria, descripcion);
        return finScoreDAO.guardar(historial);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // LÓGICA INTERNA
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Aplica un delta al puntaje actual del usuario y guarda el resultado. El
     * puntaje siempre se mantiene entre MIN_SCORE y MAX_SCORE.
     */
    private FinScoreHistorial aplicarDelta(Usuario usuario, int delta,
            String categoria, String descripcion) {
        int puntajeActual = finScoreDAO.obtenerPuntajeActual(usuario.getId());
        int nuevoPuntaje = Math.max(MIN_SCORE, Math.min(MAX_SCORE, puntajeActual + delta));

        FinScoreHistorial historial = new FinScoreHistorial(
                usuario, nuevoPuntaje, delta, categoria, descripcion);
        return finScoreDAO.guardar(historial);
    }

    /**
     * Calcula el porcentaje de la barra de progreso (0–100) para mostrar
     * visualmente entre 300 y 850.
     */
    public int calcularPorcentajeBarra(int puntaje) {
        int rango = MAX_SCORE - MIN_SCORE; // 550
        int posicion = puntaje - MIN_SCORE;
        return Math.round((float) posicion / rango * 100);
    }
}
