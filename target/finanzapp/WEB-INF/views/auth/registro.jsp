<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Crear cuenta — FinanzApp</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <style>
            body {
                background-color: #090E1A;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 2rem 0;
            }
            .auth-card {
                background-color: #0F1524;
                width: 100%;
                max-width: 500px;
                border-radius: 16px;
                border: 1px solid #1d283a;
                box-shadow: 0 0 40px #34da8d26;
            }
            .brand {
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px;

                font-size: 1.6rem;
                font-weight: 700;
                color: #f1f5f9;
            }
            .brand div{
                display:   flex;
                justify-content: center;
                align-items: center;

                background-color: #34da8d;
                border-radius: 12px;
                width: 2.25rem;
                height: 2.25rem;
            }
            .brand div svg{
                width: 1.45rem;
                height: 1.45rem;
                color: #090e1a;
            }
            .strength-bar {
                height: 4px;
                border-radius: 2px;
                transition: all 0.3s;
            }
            .text-muted-foreground{
                color: #7588a3;
            }
            .text-foreground{
                color: #f1f5f9;
            }
            .bg-inputs{
                background-color: #1d283a;
                border-color: #1d283a;
                color: #f1f5f9;
                border-radius: 10px;
                padding: 0.5rem 0.75rem;
            }
            .bg-inputs::placeholder{
                color: #75888C;
            }
            .bg-inputs:focus{
                color: #f1f5f9;
                background-color: #1d283a;
                border-color: #34da8d;
                box-shadow: none;
            }
        </style>
    </head>
    <body>
        <div class="card auth-card p-4">

            <div class="text-center mb-4">
                <div class="brand mb-2">
                    <div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-trending-up w-5 h-5 text-primary-foreground"><polyline points="22 7 13.5 15.5 8.5 10.5 2 17"></polyline><polyline points="16 7 22 7 22 13"></polyline></svg>
                    </div>
                    FinanzApp
                </div>
                <p class="small mt-1 text-muted-foreground">Comienza a mejorar tu salud financiera hoy</p>
            </div>
            <c:if test="${not empty error}">
                <div class="alert alert-danger py-2 small">
                    <i class="bi bi-exclamation-circle"></i> ${error}
                </div>
            </c:if>

            <form method="post"
                  action="${pageContext.request.contextPath}/registro"
                  novalidate id="regForm">

                <!-- Nombre -->
                <div class="mb-3">
                    <label for="nombre" class="form-label fw-semibold text-foreground">Nombre completo</label>
                    <input type="text" class="form-control bg-inputs" id="nombre" name="nombre"
                           value="${not empty nombre ? nombre : ''}"
                           placeholder="Tu nombre" required minlength="2" autocomplete="name">
                    <div class="invalid-feedback">Ingresa al menos 2 caracteres.</div>
                </div>

                <!-- Email -->
                <div class="mb-3">
                    <label for="email" class="form-label fw-semibold text-foreground">Correo electrónico</label>
                    <input type="email" class="form-control bg-inputs" id="email" name="email"
                           value="${not empty email ? email : ''}"
                           placeholder="tucorreo@ejemplo.com"
                           required autocomplete="email">
                    <div class="invalid-feedback">Ingresa un correo válido.</div>
                </div>

                <!-- Contraseña -->
                <div class="mb-1">
                    <label for="password" class="form-label fw-semibold text-foreground">Contraseña</label>
                    <div class="input-group">
                        <input type="password" class="form-control bg-inputs" id="password" name="password"
                               placeholder="Mínimo 8 caracteres" required minlength="8"
                               autocomplete="new-password" oninput="checkStrength(this.value)">
                        <button class="btn btn-outline-secondary" type="button" onclick="toggleVis('password', 'eye1')">
                            <i class="bi bi-eye" id="eye1"></i>
                        </button>
                    </div>
                </div>
                <!-- Barra de fortaleza -->
                <div class="mb-3">
                    <div class="strength-bar bg-secondary w-0" id="strengthBar"></div>
                    <small id="strengthText" class="text-muted"></small>
                </div>

                <!-- Confirmar contraseña -->
                <div class="mb-4">
                    <label for="passwordConfirm" class="form-label fw-semibold text-foreground">Confirmar contraseña</label>
                    <div class="input-group">
                        <input type="password" class="form-control bg-inputs" id="passwordConfirm"
                               name="passwordConfirm" placeholder="Repite la contraseña"
                               required autocomplete="new-password">
                        <button class="btn btn-outline-secondary" type="button"
                                onclick="toggleVis('passwordConfirm', 'eye2')">
                            <i class="bi bi-eye" id="eye2"></i>
                        </button>
                    </div>
                    <div id="matchFeedback" class="small mt-1"></div>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary py-2 px-4" style="background-color:#27BB91; border:none; color: #090e1a; font-weight: 600" id="submitBtn">
                        Crear cuenta
                    </button>
                </div>
            </form>

            <hr class="my-4">

            <p class="text-center small mb-0 text-muted-foreground">
                ¿Ya tienes cuenta?
                <a href="${pageContext.request.contextPath}/login" class="fw-semibold" style="color:#34da8d">Ingresar</a>
            </p>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                    function toggleVis(inputId, iconId) {
                                        const input = document.getElementById(inputId);
                                        const icon = document.getElementById(iconId);
                                        input.type = input.type === 'password' ? 'text' : 'password';
                                        icon.className = input.type === 'text' ? 'bi bi-eye-slash' : 'bi bi-eye';
                                    }

                                    function checkStrength(val) {
                                        const bar = document.getElementById('strengthBar');
                                        const text = document.getElementById('strengthText');
                                        let score = 0;
                                        if (val.length >= 8)
                                            score++;
                                        if (/[A-Z]/.test(val))
                                            score++;
                                        if (/[0-9]/.test(val))
                                            score++;
                                        if (/[^A-Za-z0-9]/.test(val))
                                            score++;

                                        const levels = [
                                            {w: '25%', bg: 'bg-danger', label: 'Muy débil'},
                                            {w: '50%', bg: 'bg-warning', label: 'Débil'},
                                            {w: '75%', bg: 'bg-info', label: 'Buena'},
                                            {w: '100%', bg: 'bg-success', label: 'Fuerte'},
                                        ];
                                        const lv = levels[Math.max(0, score - 1)] || levels[0];
                                        bar.style.width = val.length > 0 ? lv.w : '0';
                                        bar.className = 'strength-bar ' + lv.bg;
                                        text.textContent = val.length > 0 ? lv.label : '';
                                    }

                                    // Validar que las contraseñas coincidan en tiempo real
                                    document.getElementById('passwordConfirm').addEventListener('input', function () {
                                        const pass = document.getElementById('password').value;
                                        const fb = document.getElementById('matchFeedback');
                                        const btn = document.getElementById('submitBtn');
                                        if (this.value === '') {
                                            fb.textContent = '';
                                            return;
                                        }
                                        if (this.value === pass) {
                                            fb.innerHTML = '<span class="text-success"><i class="bi bi-check-circle"></i> Las contraseñas coinciden</span>';
                                            btn.disabled = false;
                                        } else {
                                            fb.innerHTML = '<span class="text-danger"><i class="bi bi-x-circle"></i> Las contraseñas no coinciden</span>';
                                            btn.disabled = true;
                                        }
                                    });

                                    // Validación HTML5 al enviar
                                    document.getElementById('regForm').addEventListener('submit', function (e) {
                                        if (!this.checkValidity()) {
                                            e.preventDefault();
                                            this.classList.add('was-validated');
                                        }
                                    });
        </script>
    </body>
</html>
