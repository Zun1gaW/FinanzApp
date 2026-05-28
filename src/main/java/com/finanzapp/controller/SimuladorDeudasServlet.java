package com.finanzapp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet("/simuladores/deudas")
public class SimuladorDeudasServlet extends HttpServlet {

    private ObjectMapper objectMapper;

    @Override
    public void init() {
        objectMapper = new ObjectMapper();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/simuladores/deudas.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/json;charset=UTF-8");

        try {

            double deuda1 = Double.parseDouble(req.getParameter("deuda1"));
            double tasa1 = Double.parseDouble(req.getParameter("tasa1"));

            double deuda2 = Double.parseDouble(req.getParameter("deuda2"));
            double tasa2 = Double.parseDouble(req.getParameter("tasa2"));

            double deuda3 = Double.parseDouble(req.getParameter("deuda3"));
            double tasa3 = Double.parseDouble(req.getParameter("tasa3"));

            double pagoMensual = Double.parseDouble(req.getParameter("pagoMensual"));

            Map<String, Object> snowball
                    = simular(deuda1, tasa1, deuda2, tasa2, deuda3, tasa3, pagoMensual, true);

            Map<String, Object> avalanche
                    = simular(deuda1, tasa1, deuda2, tasa2, deuda3, tasa3, pagoMensual, false);

            Map<String, Object> response = new LinkedHashMap<>();
            response.put("ok", true);
            response.put("snowball", snowball);
            response.put("avalanche", avalanche);

            resp.getWriter().write(objectMapper.writeValueAsString(response));

        } catch (Exception e) {

            Map<String, Object> error = new LinkedHashMap<>();
            error.put("ok", false);
            error.put("mensaje", "Datos inválidos");

            resp.getWriter().write(objectMapper.writeValueAsString(error));
        }
    }

    private Map<String, Object> simular(
            double deuda1, double tasa1,
            double deuda2, double tasa2,
            double deuda3, double tasa3,
            double pagoMensual,
            boolean snowball
    ) {

        double[] saldos = {deuda1, deuda2, deuda3};
        double[] tasas = {tasa1, tasa2, tasa3};

        int meses = 0;
        double intereses = 0;

        while ((saldos[0] > 0 || saldos[1] > 0 || saldos[2] > 0) && meses < 600) {

            meses++;

            for (int i = 0; i < saldos.length; i++) {

                if (saldos[i] <= 0) {
                    continue;
                }

                double interes = saldos[i] * (tasas[i] / 100 / 12);

                saldos[i] += interes;
                intereses += interes;
            }

            double restante = pagoMensual;

            int objetivo = 0;

            if (snowball) {

                double menor = Double.MAX_VALUE;

                for (int i = 0; i < saldos.length; i++) {
                    if (saldos[i] > 0 && saldos[i] < menor) {
                        menor = saldos[i];
                        objetivo = i;
                    }
                }

            } else {

                double mayor = -1;

                for (int i = 0; i < tasas.length; i++) {
                    if (saldos[i] > 0 && tasas[i] > mayor) {
                        mayor = tasas[i];
                        objetivo = i;
                    }
                }
            }

            double pago = Math.min(saldos[objetivo], restante);

            saldos[objetivo] -= pago;
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("meses", meses);
        result.put("intereses", Math.round(intereses));

        return result;
    }
}
