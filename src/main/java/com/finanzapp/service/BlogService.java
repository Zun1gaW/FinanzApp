package com.finanzapp.service;

import com.finanzapp.dto.ArticuloResumenDTO;
import com.finanzapp.model.Articulo;
import com.finanzapp.model.Categoria;
import com.finanzapp.repository.ArticuloDAO;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Lógica de negocio del módulo Blog.
 * Transforma entidades en DTOs y aplica reglas
 * (marcar como leído, puntos, paginación).
 */
public class BlogService {

    private static final int POR_PAGINA = 9;

    private final ArticuloDAO   articuloDAO;
    private final FinScoreService finScoreService;

    public BlogService() {
        this.articuloDAO    = new ArticuloDAO();
        this.finScoreService = new FinScoreService();
    }

    // Constructor para tests
    public BlogService(ArticuloDAO articuloDAO, FinScoreService finScoreService) {
        this.articuloDAO    = articuloDAO;
        this.finScoreService = finScoreService;
    }

    // ─────────────────────────────────────────────────────────────────────────
    // LISTADO
    // ─────────────────────────────────────────────────────────────────────────

    /**
     * Devuelve una página de artículos como DTOs.
     * Si usuarioId != null, marca cuáles ya fueron leídos.
     */
    public List<ArticuloResumenDTO> listar(String categoriaSlug,
                                            String busqueda,
                                            int pagina,
                                            Long usuarioId) {
        List<Articulo> articulos;
        if (busqueda != null && !busqueda.isBlank()) {
            articulos = articuloDAO.buscar(busqueda.trim(), pagina, POR_PAGINA);
        } else if (categoriaSlug != null && !categoriaSlug.isBlank()) {
            articulos = articuloDAO.listarPorCategoria(categoriaSlug, pagina, POR_PAGINA);
        } else {
            articulos = articuloDAO.listarPublicados(pagina, POR_PAGINA);
        }

        // TODO: IDs ya leídos por el usuario (para marcar en la vista)
        /*Set<Long> leidos = new HashSet<>();
        if (usuarioId != null) {
            leidos.addAll(articuloDAO.idsLeidosPorUsuario(usuarioId));
        }*/

        return articulos.stream().map(a -> {
            ArticuloResumenDTO dto = new ArticuloResumenDTO(a);
            /*dto.setLeido(leidos.contains(a.getId()));*/
            return dto;
        }).collect(Collectors.toList());
    }

    /** Total de páginas para el paginador. */
    public int totalPaginas(String categoriaSlug) {
        long total = articuloDAO.contarPublicados(categoriaSlug);
        return (int) Math.ceil((double) total / POR_PAGINA);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // DETALLE
    // ─────────────────────────────────────────────────────────────────────────

    /**
     * Busca un artículo por slug, incrementa visitas y devuelve la entidad.
     * Lanza IllegalArgumentException si no existe.
     */
    public Articulo obtenerDetalle(String slug) {
        Articulo a = articuloDAO.buscarPorSlug(slug)
            .orElseThrow(() -> new IllegalArgumentException(
                "Artículo no encontrado: " + slug));
        articuloDAO.incrementarVisitas(a.getId());
        return a;
    }

    /**
     * Devuelve artículos relacionados (misma categoría, distinto slug).
     */
    public List<ArticuloResumenDTO> relacionados(Articulo articulo) {
        return articuloDAO.relacionados(
            articulo.getCategoria().getId(), articulo.getId(), 3)
            .stream()
            .map(ArticuloResumenDTO::new)
            .collect(Collectors.toList());
    }

    // ─────────────────────────────────────────────────────────────────────────
    // CATEGORÍAS
    // ─────────────────────────────────────────────────────────────────────────

    public List<Categoria> listarCategorias() {
        return articuloDAO.listarCategorias();
    }

    // TODO: LECTURA (otorga puntos al FinScore)

    /**
     * Registra que un usuario leyó un artículo.
     * Solo otorga puntos la primera vez (idempotente).
     *
     * @return puntos otorgados (0 si ya había leído antes)
     *//*
    public int registrarLectura(Long articuloId, Long usuarioId) {
        if (articuloDAO.yaLeido(articuloId, usuarioId)) return 0;

        Articulo articulo = articuloDAO.buscarPorSlug(
            articuloDAO.buscarPorSlug("") // placeholder, se resuelve por id abajo
                .map(a -> a.getSlug()).orElse(""))
            .orElse(null);

        // Registrar lectura y otorgar puntos a través del FinScoreService
        // (se delega la persistencia de la entidad Lectura al DAO)
        // Por simplicidad en esta iteración, otorgamos puntos directamente
        // TODO: persistir entidad Lectura cuando esté mapeada como @Entity

        return 10; // puntos base por lectura
    }*/
    
    // ─────────────────────────────────────────────────────────────────────────
    // ADMIN (CRUD básico)
    // ─────────────────────────────────────────────────────────────────────────

    public Articulo guardar(Articulo articulo) {
        // Generar slug automático si no tiene
        if (articulo.getSlug() == null || articulo.getSlug().isBlank()) {
            articulo.setSlug(generarSlug(articulo.getTitulo()));
        }
        return articuloDAO.guardar(articulo);
    }

    /** Genera un slug URL-friendly desde el título. */
    private String generarSlug(String titulo) {
        return titulo.toLowerCase()
            .replaceAll("[áàäâ]", "a")
            .replaceAll("[éèëê]", "e")
            .replaceAll("[íìïî]", "i")
            .replaceAll("[óòöô]", "o")
            .replaceAll("[úùüû]", "u")
            .replaceAll("[ñ]",    "n")
            .replaceAll("[^a-z0-9\\s-]", "")
            .replaceAll("\\s+", "-")
            .replaceAll("-+", "-")
            .replaceAll("^-|-$", "");
    }
}