package com.finanzapp.controller;

import com.finanzapp.model.FinScoreHistorial;
import com.finanzapp.model.Usuario;
import com.finanzapp.service.FinScoreService;
import com.finanzapp.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;
import java.util.Optional;

/**
 * Prepara todos los datos que necesita el dashboard.
 *
 * GET /dashboard → muestra el dashboard principal
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private UsuarioService usuarioService;
    private FinScoreService finScoreService;

    @Override
    public void init() {
        usuarioService = new UsuarioService();
        finScoreService = new FinScoreService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("usuarioId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login?mensaje=sesion_expirada");
            return;
        }

        Long usuarioId = (Long) session.getAttribute("usuarioId");

        // Cargar usuario completo
        Optional<Usuario> opt = usuarioService.buscarPorId(usuarioId);
        if (opt.isEmpty()) {
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        Usuario usuario = opt.get();

        // ── FinScore ──────────────────────────────────────────────────────
        int puntaje = finScoreService.obtenerPuntajeActual(usuarioId);
        String nivel = finScoreService.obtenerNivel(puntaje);
        String colorNivel = finScoreService.obtenerColorNivel(puntaje);
        int porcentaje = finScoreService.calcularPorcentajeBarra(puntaje);

        // ── Historial reciente (últimos 10 eventos) ───────────────────────
        List<FinScoreHistorial> historialReciente
                = finScoreService.obtenerHistorialReciente(usuarioId);

        // ── Datos para la gráfica sparkline (30 días) ─────────────────────
        List<FinScoreHistorial> historial30Dias
                = finScoreService.obtenerHistorial30Dias(usuarioId);

        // Construir arrays JSON para Chart.js directamente en el Servlet
        StringBuilder labelsJson = new StringBuilder("[");
        StringBuilder puntajesJson = new StringBuilder("[");
        for (int i = 0; i < historial30Dias.size(); i++) {
            FinScoreHistorial h = historial30Dias.get(i);
            if (i > 0) {
                labelsJson.append(",");
                puntajesJson.append(",");
            }
            labelsJson.append("\"").append(
                    h.getFecha().toLocalDate().toString()).append("\"");
            puntajesJson.append(h.getPuntaje());
        }
        labelsJson.append("]");
        puntajesJson.append("]");

        // ── Pasar todo al JSP ─────────────────────────────────────────────
        req.setAttribute("usuario", usuario);
        req.setAttribute("puntaje", puntaje);
        req.setAttribute("nivel", nivel);
        req.setAttribute("colorNivel", colorNivel);
        req.setAttribute("porcentaje", porcentaje);
        req.setAttribute("historialReciente", historialReciente);
        req.setAttribute("chartLabels", labelsJson.toString());
        req.setAttribute("chartPuntajes", puntajesJson.toString());

        // Flag de bienvenida (viene del onboarding)
        req.setAttribute("bienvenida",
                "true".equals(req.getParameter("bienvenida")));

        req.getRequestDispatcher("/WEB-INF/views/dashboard/dashboard.jsp")
                .forward(req, resp);
    }
}
