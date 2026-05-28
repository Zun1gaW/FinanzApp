package com.finanzapp.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
 
@Entity
@Table(name = "usuarios")
public class Usuario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100)
    private String nombre;

    @Column(nullable = false, unique = true, length = 150)
    private String email;

    @Column(name = "password_hash", nullable = false, length = 255)
    private String passwordHash;

    @Column(unique = true, length = 50)
    private String apodo;

    // Perfil financiero
    @Column(name = "rango_ingreso", length = 30)
    private String rangoIngreso;

    @Column(name = "tiene_deudas", nullable = false)
    private boolean tieneDeudas = false;

    @Column(name = "ahorra_mes", length = 20)
    private String ahorraMes; // "nunca", "a_veces", "siempre"

    @Column(name = "tiene_presupuesto", nullable = false)
    private boolean tienePresupuesto = false;

    @Column(name = "tiene_fondo_emergencia", length = 20)
    private String tieneFondoEmergencia; // "si", "no", "parcialmente"

    @Column(name = "meta_principal", length = 30)
    private String metaPrincipal; // "pagar_deudas", "ahorrar", "invertir", "entender"

    // Estado de la cuenta
    @Column(name = "onboarding_completado", nullable = false)
    private boolean onboardingCompletado = false;

    @Column(nullable = false)
    private boolean activo = true;

    @Column(nullable = false, length = 20)
    private String rol = "USUARIO"; // "USUARIO" o "ADMIN"

    // Racha
    @Column(name = "racha_actual", nullable = false)
    private int rachaActual = 0;

    @Column(name = "ultima_actividad")
    private LocalDate ultimaActividad;

    // Timestamps
    @Column(name = "fecha_registro", nullable = false, updatable = false)
    private LocalDateTime fechaRegistro;

    @Column(name = "fecha_actualizacion", nullable = false)
    private LocalDateTime fechaActualizacion;

    @PrePersist
    protected void onCreate() {
        fechaRegistro = LocalDateTime.now();
        fechaActualizacion = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        fechaActualizacion = LocalDateTime.now();
    }

    // ─── Constructor vacío ─────────────────────────────────
    public Usuario() {}

    // ─── Constructor para registro ────────────────────────────
    public Usuario(String nombre, String email, String passwordHash) {
        this.nombre = nombre;
        this.email = email;
        this.passwordHash = passwordHash;
    }

    // ─── Getters y Setters ────────────────────────────────────────────────────

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }

    public String getApodo() { return apodo; }
    public void setApodo(String apodo) { this.apodo = apodo; }

    public String getRangoIngreso() { return rangoIngreso; }
    public void setRangoIngreso(String rangoIngreso) { this.rangoIngreso = rangoIngreso; }

    public boolean isTieneDeudas() { return tieneDeudas; }
    public void setTieneDeudas(boolean tieneDeudas) { this.tieneDeudas = tieneDeudas; }

    public String getAhorraMes() { return ahorraMes; }
    public void setAhorraMes(String ahorraMes) { this.ahorraMes = ahorraMes; }

    public boolean isTienePresupuesto() { return tienePresupuesto; }
    public void setTienePresupuesto(boolean tienePresupuesto) { this.tienePresupuesto = tienePresupuesto; }

    public String getTieneFondoEmergencia() { return tieneFondoEmergencia; }
    public void setTieneFondoEmergencia(String tieneFondoEmergencia) { this.tieneFondoEmergencia = tieneFondoEmergencia; }

    public String getMetaPrincipal() { return metaPrincipal; }
    public void setMetaPrincipal(String metaPrincipal) { this.metaPrincipal = metaPrincipal; }

    public boolean isOnboardingCompletado() { return onboardingCompletado; }
    public void setOnboardingCompletado(boolean onboardingCompletado) { this.onboardingCompletado = onboardingCompletado; }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }

    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }

    public int getRachaActual() { return rachaActual; }
    public void setRachaActual(int rachaActual) { this.rachaActual = rachaActual; }

    public LocalDate getUltimaActividad() { return ultimaActividad; }
    public void setUltimaActividad(LocalDate ultimaActividad) { this.ultimaActividad = ultimaActividad; }

    public LocalDateTime getFechaRegistro() { return fechaRegistro; }
    public LocalDateTime getFechaActualizacion() { return fechaActualizacion; }

    // ─── Nombre a mostrar: apodo si existe, sino el nombre ───────────────────
    public String getNombreMostrar() {
        return (apodo != null && !apodo.isBlank()) ? apodo : nombre;
    }

    @Override
    public String toString() {
        return "Usuario{id=" + id + ", email='" + email + "', rol='" + rol + "'}";
    }
}