package com.finanzapp.controller;

import com.finanzapp.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

/**
 * Maneja el quiz de onboarding para nuevos usuarios. GET /onboarding → muestra
 * el wizard de 6 preguntas POST /onboarding → procesa las respuestas y calcula
 * el FinScore inicial
 */
@WebServlet("/onboarding")
public class OnboardingServlet extends HttpServlet {

    private UsuarioService usuarioService;

    @Override
    public void init() {
        usuarioService = new UsuarioService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session != null && Boolean.TRUE.equals(session.getAttribute("onboardingOk"))) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        req.getRequestDispatcher("/WEB-INF/views/onboarding/onboarding.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuarioId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Long usuarioId = (Long) session.getAttribute("usuarioId");

        // Leer formulario
        String rangoIngreso = req.getParameter("rangoIngreso");
        boolean tieneDeudas = "si".equals(req.getParameter("tieneDeudas"));
        String ahorraMes = req.getParameter("ahorraMes");
        boolean tienePresupuesto = "si".equals(req.getParameter("tienePresupuesto"));
        String tieneFondoEmergencia = req.getParameter("tieneFondoEmergencia");
        String metaPrincipal = req.getParameter("metaPrincipal");

        try {
            int scoreInicial = usuarioService.completarOnboarding(
                    usuarioId, rangoIngreso, tieneDeudas, ahorraMes,
                    tienePresupuesto, tieneFondoEmergencia, metaPrincipal
            );

            // Actualizar sesión
            session.setAttribute("onboardingOk", true);
            session.setAttribute("scoreInicial", scoreInicial);

            // Redirigir al dashboard con flag para mostrar animación de bienvenida
            resp.sendRedirect(req.getContextPath() + "/dashboard?bienvenida=true");

        } catch (Exception e) {
            req.setAttribute("error", "Ocurrió un error al procesar tus respuestas. Intenta de nuevo.");
            req.getRequestDispatcher("/WEB-INF/views/onboarding/onboarding.jsp")
                    .forward(req, resp);
        }
    }
}
