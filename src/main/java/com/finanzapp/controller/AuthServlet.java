package com.finanzapp.controller;

import com.finanzapp.model.Usuario;
import com.finanzapp.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Optional;

/**
 * Maneja toda la autenticación: GET /registro → muestra formulario de registro
 * POST /registro → procesa el registro GET /login → muestra formulario de login
 * POST /login → procesa el login GET /logout → cierra la sesión
 */
@WebServlet(urlPatterns = {"/registro", "/login", "/logout"})
public class AuthServlet extends HttpServlet {

    private UsuarioService usuarioService;

    @Override
    public void init() {
        usuarioService = new UsuarioService();
    }

    // GET
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        if ("/logout".equals(path)) {
            cerrarSesion(req, resp);
            resp.sendRedirect(req.getContextPath() + "/login?mensaje=sesion_cerrada");
            return;
        }

        if (estaLogueado(req)) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        switch (path) {
            case "/registro" ->
                req.getRequestDispatcher("/WEB-INF/views/auth/registro.jsp")
                        .forward(req, resp);
            case "/login" ->
                req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp")
                        .forward(req, resp);
            default ->
                resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    // POST
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        switch (path) {
            case "/logout" -> {
                cerrarSesion(req, resp);
                resp.sendRedirect(req.getContextPath() + "/login?mensaje=sesion_cerrada");
            }
            case "/registro" ->
                procesarRegistro(req, resp);
            case "/login" ->
                procesarLogin(req, resp);
            default ->
                resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    // LÓGICA INTERNA
    private void procesarRegistro(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String nombre = req.getParameter("nombre");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirm = req.getParameter("passwordConfirm");

        // Validar que las contraseñas coincidan antes de llamar al servicio
        if (password == null || !password.equals(confirm)) {
            req.setAttribute("error", "Las contraseñas no coinciden.");
            req.setAttribute("nombre", nombre);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/WEB-INF/views/auth/registro.jsp")
                    .forward(req, resp);
            return;
        }

        try {
            Usuario usuario = usuarioService.registrar(nombre, email, password);
            // Crear sesión y redirigir al onboarding
            crearSesion(req, usuario);
            resp.sendRedirect(req.getContextPath() + "/onboarding");

        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("nombre", nombre);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/WEB-INF/views/auth/registro.jsp")
                    .forward(req, resp);
        }
    }

    private void procesarLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String redirect = req.getParameter("redirect");

        Optional<Usuario> opt = usuarioService.autenticar(email, password);

        if (opt.isPresent()) {
            Usuario usuario = opt.get();
            crearSesion(req, usuario);

            if (redirect != null && !redirect.isBlank() && redirect.startsWith("/")) {
                resp.sendRedirect(req.getContextPath() + redirect);
            } else if (!usuario.isOnboardingCompletado()) {
                resp.sendRedirect(req.getContextPath() + "/onboarding");
            } else {
                resp.sendRedirect(req.getContextPath() + "/dashboard");
            }
        } else {
            req.setAttribute("error", "Correo o contraseña incorrectos.");
            req.setAttribute("email", email);
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp")
                    .forward(req, resp);
        }
    }

    // HELPERS DE SESIÓN
    private void crearSesion(HttpServletRequest req, Usuario usuario) {
        HttpSession session = req.getSession(true);
        session.setAttribute("usuarioId", usuario.getId());
        session.setAttribute("usuarioNombre", usuario.getNombreMostrar());
        session.setAttribute("usuarioRol", usuario.getRol());
        session.setAttribute("onboardingOk", usuario.isOnboardingCompletado());
        session.setMaxInactiveInterval(30 * 60);
    }

    private void cerrarSesion(HttpServletRequest req, HttpServletResponse resp) {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.removeAttribute("usuarioId");
            session.removeAttribute("usuarioNombre");
            session.removeAttribute("usuarioRol");
            session.removeAttribute("onboardingOk");
            session.invalidate();
        }

        Cookie cookie = new Cookie("JSESSIONID", "");
        cookie.setMaxAge(0);
        cookie.setPath(req.getContextPath().isEmpty() ? "/" : req.getContextPath());
        resp.addCookie(cookie);
    }

    private boolean estaLogueado(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null && session.getAttribute("usuarioId") != null;
    }
}
