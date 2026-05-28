package com.finanzapp.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Filtro de autenticación. Si el usuario no tiene sesión activa y trata de
 * acceder a una ruta protegida, lo redirige a /login con un parámetro de
 * mensaje.
 */
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String path = request.getServletPath();

        if (path.equals("/login") || path.equals("/registro") || path.equals("/logout")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = request.getSession(false);

        Object uid = (session != null) ? session.getAttribute("usuarioId") : null;
        boolean loggedIn = (uid != null);

        if (loggedIn) {
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            chain.doFilter(req, res);
        } else {
            String urlIntentada = request.getRequestURI();
            response.sendRedirect(request.getContextPath()
                    + "/login?mensaje=sesion_expirada&redirect=" + urlIntentada);
        }
    }
}
