package com.finanzapp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.finanzapp.model.Usuario;
import com.finanzapp.service.FinScoreService;
import com.finanzapp.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Optional;

/**
 * Simulador de crédito. 
 * GET /simuladores/credito → muestra el formulario 
 * POST /simuladores/credito → calcula y devuelve JSON (AJAX) 
 * POST /simuladores/credito/aceptar → el usuario "acepta" el crédito simulado
 * 
 */
@WebServlet(urlPatterns = {"/simuladores/credito", "/simuladores/credito/aceptar"})
public class SimuladorCreditoServlet extends HttpServlet {

    private UsuarioService usuarioService;
    private FinScoreService finScoreService;
    private ObjectMapper objectMapper;

    @Override
    public void init() {
        usuarioService = new UsuarioService();
        finScoreService = new FinScoreService();
        objectMapper = new ObjectMapper();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/simuladores/credito.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath()
                + (req.getPathInfo() != null ? req.getPathInfo() : "");

        if (path.endsWith("/aceptar")) {
            aceptarCredito(req, resp);
        } else {
            calcularCredito(req, resp);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // CALCULAR — devuelve JSON con los resultados
    // ─────────────────────────────────────────────────────────────────────────
    private void calcularCredito(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/json;charset=UTF-8");

        try {
            double monto = Double.parseDouble(req.getParameter("monto"));
            int plazoMeses = Integer.parseInt(req.getParameter("plazoMeses"));
            double tasaAnual = Double.parseDouble(req.getParameter("tasaAnual"));

            // Validaciones básicas
            if (monto <= 0 || plazoMeses <= 0 || tasaAnual < 0) {
                responderError(resp, "Los valores deben ser positivos.");
                return;
            }
            if (monto > 1_000_000) {
                responderError(resp, "El monto máximo es 1,000,000.");
                return;
            }
            if (plazoMeses > 360) {
                responderError(resp, "El plazo máximo es 360 meses (30 años).");
                return;
            }

            // ── Cálculo de amortización francesa ─────────────────────────
            double tasaMensual = tasaAnual / 100.0 / 12.0;
            double cuotaMensual;

            if (tasaMensual == 0) {
                cuotaMensual = monto / plazoMeses;
            } else {
                // Fórmula: M = P * [r(1+r)^n] / [(1+r)^n - 1]
                double factor = Math.pow(1 + tasaMensual, plazoMeses);
                cuotaMensual = monto * (tasaMensual * factor) / (factor - 1);
            }

            double totalPagar = cuotaMensual * plazoMeses;
            double totalIntereses = totalPagar - monto;

            // ── Tabla de amortización (para la gráfica) ───────────────────
            double[] capital = new double[plazoMeses];
            double[] interes = new double[plazoMeses];
            double[] saldo = new double[plazoMeses];
            double saldoAct = monto;

            for (int i = 0; i < plazoMeses; i++) {
                double interesM = saldoAct * tasaMensual;
                double capitalM = cuotaMensual - interesM;
                saldoAct -= capitalM;
                capital[i] = redondear(capitalM);
                interes[i] = redondear(interesM);
                saldo[i] = redondear(Math.max(0, saldoAct));
            }

            // ── Impacto en FinScore ───────────────────────────────────────
            // Ratio deuda/ingreso estimado (sin ingreso real, mostramos impacto potencial)
            Map<String, Object> impacto = new LinkedHashMap<>();
            impacto.put("pagandoATiempo",
                    "+" + FinScoreService.PUNTOS_PAGO_TIEMPO + " pts por mes puntual");
            impacto.put("pagandoTardio",
                    FinScoreService.PUNTOS_PAGO_TARDIO + " pts por mes tardío");
            impacto.put("sinPagar3Meses",
                    FinScoreService.PUNTOS_SIN_PAGO_3MESES + " pts si no pagas 3 meses");

            // ── Respuesta JSON ────────────────────────────────────────────
            Map<String, Object> resultado = new LinkedHashMap<>();
            resultado.put("cuotaMensual", redondear(cuotaMensual));
            resultado.put("totalPagar", redondear(totalPagar));
            resultado.put("totalIntereses", redondear(totalIntereses));
            resultado.put("plazoMeses", plazoMeses);
            resultado.put("monto", monto);
            resultado.put("tasaAnual", tasaAnual);
            resultado.put("capital", capital);
            resultado.put("interes", interes);
            resultado.put("saldo", saldo);
            resultado.put("impactoScore", impacto);
            resultado.put("ok", true);

            resp.getWriter().write(objectMapper.writeValueAsString(resultado));

        } catch (NumberFormatException e) {
            responderError(resp, "Por favor ingresa valores numéricos válidos.");
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // ACEPTAR — el usuario "toma" el crédito ficticio
    // ─────────────────────────────────────────────────────────────────────────
    private void aceptarCredito(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/json;charset=UTF-8");

        HttpSession session = req.getSession(false);
        Long usuarioId = (session != null) ? (Long) session.getAttribute("usuarioId") : null;
        if (usuarioId == null) {
            responderError(resp, "Sesión no válida.");
            return;
        }

        Optional<Usuario> opt = usuarioService.buscarPorId(usuarioId);
        if (opt.isEmpty()) {
            responderError(resp, "Usuario no encontrado.");
            return;
        }

        // Registrar el impacto inicial en el FinScore
        // (aceptar un crédito es neutro, los puntos vienen de los pagos)
        Map<String, Object> respuesta = new LinkedHashMap<>();
        respuesta.put("ok", true);
        respuesta.put("mensaje", "Crédito activado. Cada pago puntual sumará +"
                + FinScoreService.PUNTOS_PAGO_TIEMPO + " a tu FinScore.");
        respuesta.put("finScoreActual",
                finScoreService.obtenerPuntajeActual(usuarioId));

        resp.getWriter().write(objectMapper.writeValueAsString(respuesta));
    }

    // ─────────────────────────────────────────────────────────────────────────
    // HELPERS
    // ─────────────────────────────────────────────────────────────────────────
    private double redondear(double valor) {
        return Math.round(valor * 100.0) / 100.0;
    }

    private void responderError(HttpServletResponse resp, String mensaje)
            throws IOException {
        Map<String, Object> error = new LinkedHashMap<>();
        error.put("ok", false);
        error.put("mensaje", mensaje);
        resp.getWriter().write(objectMapper.writeValueAsString(error));
    }
}
