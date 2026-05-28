package com.finanzapp.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "simulaciones")
public class Simulacion {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "usuario_id", nullable = false)
    private Usuario usuario;

    @Column(nullable = false, length = 30)
    private String tipo; // "credito", "deuda", "ahorro", "presupuesto"

    // JSON guardado como String — se serializa/deserializa con Jackson en el servicio
    @Column(nullable = false, columnDefinition = "JSON")
    private String parametros;

    @Column(nullable = false, columnDefinition = "JSON")
    private String resultado;

    @Column(nullable = false)
    private boolean activo = false; // true si el usuario "aceptó" la simulación

    @Column(nullable = false, updatable = false)
    private LocalDateTime fecha;

    @PrePersist
    protected void onCreate() {
        fecha = LocalDateTime.now();
    }

    // ─── Constructor vacío requerido por JPA ─────────────────────────────────
    public Simulacion() {}

    // ─── Constructor de conveniencia ──────────────────────────────────────────
    public Simulacion(Usuario usuario, String tipo, String parametros, String resultado) {
        this.usuario = usuario;
        this.tipo = tipo;
        this.parametros = parametros;
        this.resultado = resultado;
    }

    // ─── Getters y Setters ────────────────────────────────────────────────────

    public Long getId() { return id; }

    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public String getParametros() { return parametros; }
    public void setParametros(String parametros) { this.parametros = parametros; }

    public String getResultado() { return resultado; }
    public void setResultado(String resultado) { this.resultado = resultado; }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }

    public LocalDateTime getFecha() { return fecha; }
}