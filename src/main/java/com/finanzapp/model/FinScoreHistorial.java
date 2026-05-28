package com.finanzapp.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "finscore_historial",
       indexes = @Index(name = "idx_finscore_usuario_fecha",
                        columnList = "usuario_id, fecha DESC"))
public class FinScoreHistorial {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "usuario_id", nullable = false)
    private Usuario usuario;

    @Column(nullable = false)
    private int puntaje; // valor resultante entre 300 y 850

    @Column(nullable = false)
    private int delta; // cuánto cambió (+20, -25, etc.)

    @Column(nullable = false, length = 50)
    private String categoria; // "pago", "ahorro", "educacion", "deuda", "engagement"

    @Column(nullable = false, length = 255)
    private String descripcion; // texto legible para el usuario

    @Column(nullable = false)
    private LocalDateTime fecha;

    @PrePersist
    protected void onCreate() {
        fecha = LocalDateTime.now();
    }

    // ─── Constructor vacío ─────────────────────────────────
    public FinScoreHistorial() {}

    // ─── Constructor  ──────────────────────────────────────────
    public FinScoreHistorial(Usuario usuario, int puntaje, int delta,
                              String categoria, String descripcion) {
        this.usuario = usuario;
        this.puntaje = puntaje;
        this.delta = delta;
        this.categoria = categoria;
        this.descripcion = descripcion;
    }

    // ─── Getters y Setters ────────────────────────────────────────────────────

    public Long getId() { return id; }

    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }

    public int getPuntaje() { return puntaje; }
    public void setPuntaje(int puntaje) { this.puntaje = puntaje; }

    public int getDelta() { return delta; }
    public void setDelta(int delta) { this.delta = delta; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public LocalDateTime getFecha() { return fecha; }

    // ─── Helpers para la vista ────────────────────────────────────────────────

    /** Devuelve el delta con signo para mostrar en UI: "+20" o "-25" */
    public String getDeltaFormateado() {
        return delta >= 0 ? "+" + delta : String.valueOf(delta);
    }

    /** True si el cambio fue positivo */
    public boolean isPositivo() {
        return delta > 0;
    }
}