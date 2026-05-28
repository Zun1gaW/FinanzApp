package com.finanzapp.controller;

import com.finanzapp.dto.ArticuloResumenDTO;
import com.finanzapp.model.Articulo;
import com.finanzapp.model.Categoria;
import com.finanzapp.service.BlogService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

/**
 * Controlador del módulo Blog.
 *
 * GET /blog → listado paginado GET /blog?cat=credito → filtrado por categoría
 * GET /blog?q=texto → búsqueda GET /blog/articulo/{slug} → detalle del artículo
 */
@WebServlet(urlPatterns = {"/blog", "/blog/*"})
public class BlogServlet extends HttpServlet {

    private BlogService blogService;

    @Override
    public void init() {
        blogService = new BlogService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo(); // null para /blog, "/articulo/slug" para /blog/articulo/slug

        if (pathInfo != null && pathInfo.startsWith("/articulo/")) {
            mostrarDetalle(req, resp, pathInfo);
        } else {
            mostrarListado(req, resp);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // LISTADO
    // ─────────────────────────────────────────────────────────────────────────
    private void mostrarListado(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String categoriaSlug = req.getParameter("cat");
        String busqueda = req.getParameter("q");
        int pagina = parsePagina(req.getParameter("p"));

        Long usuarioId = obtenerUsuarioId(req);

        // Datos para la vista
        List<ArticuloResumenDTO> articulos
                = blogService.listar(categoriaSlug, busqueda, pagina, usuarioId);
        List<Categoria> categorias = blogService.listarCategorias();
        int totalPaginas = blogService.totalPaginas(categoriaSlug);

        req.setAttribute("articulos", articulos);
        req.setAttribute("categorias", categorias);
        req.setAttribute("categoriaActiva", categoriaSlug);
        req.setAttribute("busqueda", busqueda);
        req.setAttribute("paginaActual", pagina);
        req.setAttribute("totalPaginas", totalPaginas);
        req.setAttribute("pageTitle", "Blog financiero");

        req.getRequestDispatcher("/WEB-INF/views/blog/listado.jsp")
                .forward(req, resp);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // DETALLE
    // ─────────────────────────────────────────────────────────────────────────
    private void mostrarDetalle(HttpServletRequest req, HttpServletResponse resp,
            String pathInfo) throws ServletException, IOException {

        // /articulo/como-mejorar-credito  →  slug = como-mejorar-credito
        String slug = pathInfo.substring("/articulo/".length());
        if (slug.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/blog");
            return;
        }

        try {
            Articulo articulo = blogService.obtenerDetalle(slug);
            List<ArticuloResumenDTO> relacionados = blogService.relacionados(articulo);
            List<Categoria> categorias = blogService.listarCategorias();

            boolean yaLeido = false;
            Long usuarioId = obtenerUsuarioId(req);
            if (usuarioId != null) {
                // TODO: marcar como leído y otorgar puntos si es primera vez
                // blogService.registrarLectura(articulo.getId(), usuarioId);
                yaLeido = true; // simplificado hasta implementar Lectura como @Entity
            }

            req.setAttribute("articulo", articulo);
            req.setAttribute("relacionados", relacionados);
            req.setAttribute("categorias", categorias);
            req.setAttribute("yaLeido", yaLeido);
            req.setAttribute("pageTitle", articulo.getTitulo());

            req.getRequestDispatcher("/WEB-INF/views/blog/detalle.jsp")
                    .forward(req, resp);

        } catch (IllegalArgumentException e) {
            resp.sendError(404, "Artículo no encontrado");
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // HELPERS
    // ─────────────────────────────────────────────────────────────────────────
    private int parsePagina(String param) {
        try {
            return Math.max(1, Integer.parseInt(param));
        } catch (Exception e) {
            return 1;
        }
    }

    private Long obtenerUsuarioId(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) {
            return null;
        }
        return (Long) session.getAttribute("usuarioId");
    }
}
