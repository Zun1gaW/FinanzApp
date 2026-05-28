package com.finanzapp.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "articulos")
public class Articulo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 255)
    private String titulo;

    @Column(nullable = false, length = 500)
    private String resumen;

    @Column(nullable = false, columnDefinition = "LONGTEXT")
    private String contenido;

    @Column(nullable = false, unique = true, length = 255)
    private String slug;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "categoria_id", nullable = false)
    private Categoria categoria;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "autor_id", nullable = false)
    private Usuario autor;

    @Column(name = "imagen_url", length = 500)
    private String imagenUrl;

    @Column(nullable = false)
    private boolean publicado = false;

    @Column(name = "fecha_publicacion")
    private LocalDateTime fechaPublicacion;

    @Column(name = "tiempo_lectura_min", nullable = false)
    private int tiempoLecturaMin = 5;

    @Column(nullable = false, length = 20)
    private String nivel = "basico"; // basico, intermedio, avanzado

    @Column(nullable = false)
    private long visitas = 0;

    @Column(name = "puntos_lectura", nullable = false)
    private int puntosLectura = 10;

    @Column(name = "fecha_creacion", nullable = false, updatable = false)
    private LocalDateTime fechaCreacion;

    @Column(name = "fecha_actualizacion", nullable = false)
    private LocalDateTime fechaActualizacion;

    @PrePersist
    protected void onCreate() {
        fechaCreacion = LocalDateTime.now();
        fechaActualizacion = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        fechaActualizacion = LocalDateTime.now();
    }

    public Articulo() {}

    // ── Getters y Setters ──────────────────────────────────────────────────────
    public Long getId()                          { return id; }
    public String getTitulo()                    { return titulo; }
    public void setTitulo(String titulo)         { this.titulo = titulo; }
    public String getResumen()                   { return resumen; }
    public void setResumen(String resumen)       { this.resumen = resumen; }
    public String getContenido()                 { return contenido; }
    public void setContenido(String contenido)   { this.contenido = contenido; }
    public String getSlug()                      { return slug; }
    public void setSlug(String slug)             { this.slug = slug; }
    public Categoria getCategoria()              { return categoria; }
    public void setCategoria(Categoria categoria){ this.categoria = categoria; }
    public Usuario getAutor()                    { return autor; }
    public void setAutor(Usuario autor)          { this.autor = autor; }
    public String getImagenUrl()                 { return imagenUrl; }
    public void setImagenUrl(String imagenUrl)   { this.imagenUrl = imagenUrl; }
    public boolean isPublicado()                 { return publicado; }
    public void setPublicado(boolean publicado)  { this.publicado = publicado; }
    public LocalDateTime getFechaPublicacion()   { return fechaPublicacion; }
    public void setFechaPublicacion(LocalDateTime f) { this.fechaPublicacion = f; }
    public int getTiempoLecturaMin()             { return tiempoLecturaMin; }
    public void setTiempoLecturaMin(int t)       { this.tiempoLecturaMin = t; }
    public String getNivel()                     { return nivel; }
    public void setNivel(String nivel)           { this.nivel = nivel; }
    public long getVisitas()                     { return visitas; }
    public void setVisitas(long visitas)         { this.visitas = visitas; }
    public int getPuntosLectura()                { return puntosLectura; }
    public void setPuntosLectura(int p)          { this.puntosLectura = p; }
    public LocalDateTime getFechaCreacion()      { return fechaCreacion; }
    public LocalDateTime getFechaActualizacion() { return fechaActualizacion; }

    /** Etiqueta legible del nivel */
    public String getNivelLabel() {
        return switch (nivel) {
            case "intermedio" -> "Intermedio";
            case "avanzado"   -> "Avanzado";
            default           -> "Básico";
        };
    }
}