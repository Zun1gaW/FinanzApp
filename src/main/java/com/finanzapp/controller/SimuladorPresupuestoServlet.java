package com.finanzapp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet("/simuladores/presupuesto")
public class SimuladorPresupuestoServlet extends HttpServlet {

    private ObjectMapper objectMapper;

    @Override
    public void init() {
        objectMapper = new ObjectMapper();
    }

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher(
                "/WEB-INF/views/simuladores/presupuesto.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/json;charset=UTF-8");

        try {

            double ingreso
                    = Double.parseDouble(req.getParameter("ingreso"));

            double vivienda
                    = Double.parseDouble(req.getParameter("vivienda"));

            double comida
                    = Double.parseDouble(req.getParameter("comida"));

            double transporte
                    = Double.parseDouble(req.getParameter("transporte"));

            double ocio
                    = Double.parseDouble(req.getParameter("ocio"));

            double ahorro
                    = Double.parseDouble(req.getParameter("ahorro"));

            // VALIDACIONES
            if (ingreso <= 0) {
                responderError(resp,
                        "El ingreso debe ser mayor a 0.");
                return;
            }

            if (vivienda < 0
                    || comida < 0
                    || transporte < 0
                    || ocio < 0
                    || ahorro < 0) {

                responderError(resp,
                        "Los gastos no pueden ser negativos.");
                return;
            }

            // CÁLCULOS
            double gastosTotales
                    = vivienda
                    + comida
                    + transporte
                    + ocio
                    + ahorro;

            double saldoDisponible
                    = ingreso - gastosTotales;

            double porcentajeAhorro
                    = (ahorro / ingreso) * 100.0;

            String estadoFinanciero;
            int impactoScore;

            if (saldoDisponible < 0) {

                estadoFinanciero = "Riesgoso";
                impactoScore = -12;

            } else if (porcentajeAhorro >= 20) {

                estadoFinanciero = "Excelente";
                impactoScore = 15;

            } else {

                estadoFinanciero = "Saludable";
                impactoScore = 8;
            }

            // RESPUESTA
            Map<String, Object> result
                    = new LinkedHashMap<>();

            result.put("ok", true);

            result.put("ingreso",
                    redondear(ingreso));

            result.put("gastosTotales",
                    redondear(gastosTotales));

            result.put("saldoDisponible",
                    redondear(saldoDisponible));

            result.put("porcentajeAhorro",
                    redondear(porcentajeAhorro));

            result.put("estadoFinanciero",
                    estadoFinanciero);

            result.put("impactoScore",
                    impactoScore);

            // DATOS PARA CHART
            result.put("labels", new String[]{
                "Vivienda",
                "Comida",
                "Transporte",
                "Entretenimiento",
                "Ahorro"
            });

            result.put("data", new double[]{
                redondear(vivienda),
                redondear(comida),
                redondear(transporte),
                redondear(ocio),
                redondear(ahorro)
            });

            resp.getWriter().write(
                    objectMapper.writeValueAsString(result)
            );

        } catch (NumberFormatException e) {

            responderError(resp,
                    "Ingresa valores numéricos válidos.");
        }
    }

    // ───────────────── HELPERS ─────────────────
    private double redondear(double valor) {
        return Math.round(valor * 100.0) / 100.0;
    }

    private void responderError(HttpServletResponse resp,
            String mensaje)
            throws IOException {

        Map<String, Object> error
                = new LinkedHashMap<>();

        error.put("ok", false);
        error.put("mensaje", mensaje);

        resp.getWriter().write(
                objectMapper.writeValueAsString(error)
        );
    }
}
