package com.finanzapp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/simuladores/ahorros")
public class SimuladorAhorrosServlet extends HttpServlet {

    private ObjectMapper objectMapper;

    @Override
    public void init() {
        objectMapper = new ObjectMapper();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/simuladores/ahorros.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/json;charset=UTF-8");

        try {

            double capitalInicial
                    = Double.parseDouble(req.getParameter("capitalInicial"));

            double aporteMensual
                    = Double.parseDouble(req.getParameter("aporteMensual"));

            double tasaAnual
                    = Double.parseDouble(req.getParameter("tasaAnual"));

            int anios
                    = Integer.parseInt(req.getParameter("anios"));

            // ── Validaciones ─────────────────────────────────────────────
            if (capitalInicial < 0
                    || aporteMensual < 0
                    || tasaAnual < 0
                    || anios <= 0) {

                responderError(resp,
                        "Todos los valores deben ser positivos.");
                return;
            }

            if (anios > 50) {
                responderError(resp,
                        "El horizonte máximo es 50 años.");
                return;
            }

            // ── Cálculos ────────────────────────────────────────────────
            double tasaMensual = tasaAnual / 100.0 / 12.0;

            double saldo = capitalInicial;
            double totalAportado = capitalInicial;

            List<Integer> labels = new ArrayList<>();
            List<Double> saldoData = new ArrayList<>();
            List<Double> aportadoData = new ArrayList<>();

            for (int mes = 1; mes <= anios * 12; mes++) {

                saldo = saldo * (1 + tasaMensual) + aporteMensual;

                totalAportado += aporteMensual;

                // Guardar datos por año
                if (mes % 12 == 0) {

                    labels.add(mes / 12);

                    saldoData.add(redondear(saldo));

                    aportadoData.add(redondear(totalAportado));
                }
            }

            double interesesGanados = saldo - totalAportado;

            double multiplicador
                    = totalAportado == 0
                            ? 0
                            : saldo / totalAportado;

            // ── Impacto FinScore ───────────────────────────────────────
            int impactoScore;

            if (aporteMensual >= 1000) {
                impactoScore = 20;
            } else if (aporteMensual >= 500) {
                impactoScore = 15;
            } else {
                impactoScore = 8;
            }

            // ── Respuesta JSON ─────────────────────────────────────────
            Map<String, Object> result = new LinkedHashMap<>();

            result.put("ok", true);

            result.put("saldoFinal",
                    redondear(saldo));

            result.put("totalAportado",
                    redondear(totalAportado));

            result.put("interesesGanados",
                    redondear(interesesGanados));

            result.put("multiplicador",
                    redondear(multiplicador));

            result.put("impactoScore",
                    impactoScore);

            result.put("labels",
                    labels);

            result.put("saldoData",
                    saldoData);

            result.put("aportadoData",
                    aportadoData);

            resp.getWriter()
                    .write(objectMapper.writeValueAsString(result));

        } catch (NumberFormatException e) {

            responderError(resp,
                    "Ingresa valores numéricos válidos.");
        }
    }

    // ────────────────────────────────────────────────────────────────
    // HELPERS
    // ────────────────────────────────────────────────────────────────
    private double redondear(double value) {
        return Math.round(value * 100.0) / 100.0;
    }

    private void responderError(HttpServletResponse resp,
            String mensaje) throws IOException {

        Map<String, Object> error = new LinkedHashMap<>();

        error.put("ok", false);
        error.put("mensaje", mensaje);

        resp.getWriter()
                .write(objectMapper.writeValueAsString(error));
    }
}
