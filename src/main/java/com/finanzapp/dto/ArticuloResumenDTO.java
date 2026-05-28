package com.finanzapp.dto;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * DTO ligero para tarjetas del listado. No incluye el contenido completo — solo
 * lo necesario para la card.
 */
public class ArticuloResumenDTO {

    private Long id;
    private String titulo;
    private String resumen;
    private String slug;
    private String imagenUrl;

    // Categoría
    private String categoriaNombre;
    private String categoriaSlug;
    private String categoriaColor;
    private String categoriaIcono;

    // Metadatos
    private String autorNombre;
    private int tiempoLecturaMin;
    private String nivel;
    private long visitas;
    private int puntosLectura;

    private LocalDateTime fechaPublicacion;

    // Si el usuario actual ya lo leyó
    private boolean leido = false;

    // ── Constructores ─────────────────────────────────────────────────────────
    public ArticuloResumenDTO() {
    }

    public ArticuloResumenDTO(com.finanzapp.model.Articulo a) {
        this.id = a.getId();
        this.titulo = a.getTitulo();
        this.resumen = a.getResumen();
        this.slug = a.getSlug();
        this.imagenUrl = a.getImagenUrl();
        this.tiempoLecturaMin = a.getTiempoLecturaMin();
        this.nivel = a.getNivel();
        this.visitas = a.getVisitas();
        this.puntosLectura = a.getPuntosLectura();
        this.fechaPublicacion = a.getFechaPublicacion();
        this.autorNombre = a.getAutor().getNombreMostrar();

        if (a.getCategoria() != null) {
            this.categoriaNombre = a.getCategoria().getNombre();
            this.categoriaSlug = a.getCategoria().getSlug();
            this.categoriaColor = a.getCategoria().getColor();
            this.categoriaIcono = a.getCategoria().getIcono();
        }
    }

    // ── Helpers de vista ──────────────────────────────────────────────────────
    public String getFechaFormateada() {
        if (fechaPublicacion == null) {
            return "";
        }
        return fechaPublicacion.format(
                DateTimeFormatter.ofPattern("dd MMM yyyy", new Locale("es", "PE")));
    }

    public String getNivelLabel() {
        return switch (nivel != null ? nivel : "") {
            case "intermedio" ->
                "Intermedio";
            case "avanzado" ->
                "Avanzado";
            default ->
                "Básico";
        };
    }

    // ── Getters y Setters ─────────────────────────────────────────────────────
    public Long getId() {
        return id;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getResumen() {
        return resumen;
    }

    public String getSlug() {
        return slug;
    }

    public String getImagenUrl() {
        return imagenUrl;
    }

    public String getCategoriaNombre() {
        return categoriaNombre;
    }

    public String getCategoriaSlug() {
        return categoriaSlug;
    }

    public String getCategoriaColor() {
        return categoriaColor;
    }

    public String getCategoriaIcono() {
        return categoriaIcono;
    }

    public String getAutorNombre() {
        return autorNombre;
    }

    public int getTiempoLecturaMin() {
        return tiempoLecturaMin;
    }

    public String getNivel() {
        return nivel;
    }

    public long getVisitas() {
        return visitas;
    }

    public int getPuntosLectura() {
        return puntosLectura;
    }

    public LocalDateTime getFechaPublicacion() {
        return fechaPublicacion;
    }

    public boolean isLeido() {
        return leido;
    }

    public void setLeido(boolean l) {
        this.leido = l;
    }
}
