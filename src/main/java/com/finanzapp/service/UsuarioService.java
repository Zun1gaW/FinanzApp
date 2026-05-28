package com.finanzapp.service;

import at.favre.lib.crypto.bcrypt.BCrypt;
import com.finanzapp.model.Usuario;
import com.finanzapp.repository.UsuarioDAO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Optional;

/**
 * Lógica de negocio para usuarios. Maneja registro, autenticación y
 * actualización del perfil.
 */
public class UsuarioService {

    private static final Logger log = LoggerFactory.getLogger(UsuarioService.class);
    private static final int BCRYPT_COST = 12;

    private final UsuarioDAO usuarioDAO;
    private final FinScoreService finScoreService;

    public UsuarioService() {
        this.usuarioDAO = new UsuarioDAO();
        this.finScoreService = new FinScoreService();
    }

    // Constructor para inyección en tests
    public UsuarioService(UsuarioDAO usuarioDAO, FinScoreService finScoreService) {
        this.usuarioDAO = usuarioDAO;
        this.finScoreService = finScoreService;
    }

    // ─────────────────────────────────────────────────────────────────────────
    // REGISTRO
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Registra un nuevo usuario.
     *
     * @throws IllegalArgumentException si el email ya está en uso o los datos
     * son inválidos
     */
    public Usuario registrar(String nombre, String email, String password) {
        validarCamposRegistro(nombre, email, password);

        String emailNorm = email.toLowerCase().trim();
        if (usuarioDAO.existePorEmail(emailNorm)) {
            throw new IllegalArgumentException("Ya existe una cuenta con ese correo electrónico.");
        }

        // Hash de la contraseña
        String hash = BCrypt.withDefaults().hashToString(BCRYPT_COST, password.toCharArray());

        Usuario usuario = new Usuario(nombre.trim(), emailNorm, hash);
        usuario = usuarioDAO.guardar(usuario);

        log.info("Nuevo usuario registrado: id={}, email={}", usuario.getId(), usuario.getEmail());
        return usuario;
    }

    private void validarCamposRegistro(String nombre, String email, String password) {
        if (nombre == null || nombre.isBlank()) {
            throw new IllegalArgumentException("El nombre es obligatorio.");
        }
        if (nombre.trim().length() < 2) {
            throw new IllegalArgumentException("El nombre debe tener al menos 2 caracteres.");
        }
        if (email == null || !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            throw new IllegalArgumentException("El correo electrónico no es válido.");
        }
        if (password == null || password.length() < 8) {
            throw new IllegalArgumentException("La contraseña debe tener al menos 8 caracteres.");
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // LOGIN
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Autentica al usuario con email y contraseña.
     *
     * @return Optional con el usuario si las credenciales son válidas,
     * Optional.empty() si no coinciden.
     */
    public Optional<Usuario> autenticar(String email, String password) {
        if (email == null || password == null) {
            return Optional.empty();
        }

        Optional<Usuario> opt = usuarioDAO.buscarPorEmail(email.toLowerCase().trim());
        if (opt.isEmpty()) {
            return Optional.empty();
        }

        Usuario usuario = opt.get();
        BCrypt.Result result = BCrypt.verifyer().verify(
                password.toCharArray(), usuario.getPasswordHash());

        if (!result.verified) {
            log.warn("Intento de login fallido para email={}", email);
            return Optional.empty();
        }

        log.info("Login exitoso: id={}", usuario.getId());
        return Optional.of(usuario);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // ONBOARDING
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Guarda las respuestas del onboarding y calcula el FinScore inicial.
     *
     * @return el FinScore inicial calculado (entre 350 y 650)
     */
    public int completarOnboarding(Long usuarioId,
            String rangoIngreso,
            boolean tieneDeudas,
            String ahorraMes,
            boolean tienePresupuesto,
            String tieneFondoEmergencia,
            String metaPrincipal) {

        Usuario usuario = usuarioDAO.buscarPorId(usuarioId)
                .orElseThrow(() -> new IllegalArgumentException("Usuario no encontrado"));

        // Guardar respuestas del onboarding
        usuario.setRangoIngreso(rangoIngreso);
        usuario.setTieneDeudas(tieneDeudas);
        usuario.setAhorraMes(ahorraMes);
        usuario.setTienePresupuesto(tienePresupuesto);
        usuario.setTieneFondoEmergencia(tieneFondoEmergencia);
        usuario.setMetaPrincipal(metaPrincipal);
        usuario.setOnboardingCompletado(true);
        usuarioDAO.actualizar(usuario);

        // Calcular FinScore inicial basado en las respuestas
        int scoreInicial = calcularScoreInicial(tieneDeudas, ahorraMes,
                tienePresupuesto, tieneFondoEmergencia);

        // Registrar el puntaje inicial en el historial
        finScoreService.registrarCambio(usuario, scoreInicial, scoreInicial,
                "registro", "Puntaje inicial calculado a partir del onboarding");

        log.info("Onboarding completado para userId={}, scoreInicial={}", usuarioId, scoreInicial);
        return scoreInicial;
    }

    /**
     * Calcula el FinScore inicial basado en las respuestas del onboarding.
     * Rango: 350–650 (nunca empieza en 300 ni en 850).
     */
    private int calcularScoreInicial(boolean tieneDeudas, String ahorraMes,
            boolean tienePresupuesto, String tieneFondoEmergencia) {
        int score = 500; // base

        if (!tieneDeudas) {
            score += 60;
        } else {
            score -= 60;
        }

        if ("siempre".equals(ahorraMes)) {
            score += 50;
        } else if ("a_veces".equals(ahorraMes)) {
            score += 20;
        } else {
            score -= 20;
        }

        if (tienePresupuesto) {
            score += 30;
        }

        if ("si".equals(tieneFondoEmergencia)) {
            score += 40;
        } else if ("parcialmente".equals(tieneFondoEmergencia)) {
            score += 15;
        } else {
            score -= 20;
        }

        // Limitar al rango 350–650
        return Math.max(350, Math.min(650, score));
    }

    public Optional<Usuario> buscarPorId(Long id) {
        return usuarioDAO.buscarPorId(id);
    }

    public Usuario actualizar(Usuario usuario) {
        return usuarioDAO.actualizar(usuario);
    }
}
