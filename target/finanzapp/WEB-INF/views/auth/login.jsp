<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Ingresar — FinanzApp</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <style>
            body {
                background-color: #090E1A;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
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

            <!-- Logo -->
            <div class="text-center mb-4">
                <div class="brand mb-2">
                    <div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-trending-up w-5 h-5 text-primary-foreground"><polyline points="22 7 13.5 15.5 8.5 10.5 2 17"></polyline><polyline points="16 7 22 7 22 13"></polyline></svg>
                    </div>
                    FinanzApp
                </div>
                <p class="text-muted-foreground small mt-1">Ingresa a tu cuenta</p>
            </div>

            <!-- Mensaje de sesión expirada u otros -->
            <c:if test="${param.mensaje eq 'sesion_expirada'}">
                <div class="alert alert-warning py-2 small">
                    <i class="bi bi-clock"></i> Tu sesión expiró. Ingresa de nuevo.
                </div>
            </c:if>
            <c:if test="${param.mensaje eq 'sesion_cerrada'}">
                <div class="alert alert-success py-2 small">
                    <i class="bi bi-check-circle"></i> Sesión cerrada correctamente.
                </div>
            </c:if>

            <!-- Error de credenciales -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger py-2 small">
                    <i class="bi bi-exclamation-circle"></i> ${error}
                </div>
            </c:if>

            <!-- Formulario -->
            <form method="post"
                  action="${pageContext.request.contextPath}/login"
                  novalidate id="loginForm">

                <c:if test="${not empty param.redirect}">
                    <input type="hidden" name="redirect" value="${param.redirect}">
                </c:if>

                <div class="mb-3">
                    <label for="email" class="form-label fw-semibold text-foreground">Correo electrónico</label>
                    <input type="email" class="form-control bg-inputs" id="email" name="email"
                           value="${not empty email ? email : ''}"
                           placeholder="tucorreo@ejemplo.com"
                           required autocomplete="email">
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label fw-semibold text-foreground">Contraseña</label>
                    <div class="input-group">
                        <input type="password" class="form-control bg-inputs" id="password" name="password"
                               placeholder="••••••••" required autocomplete="current-password">
                        <button class="btn btn-outline-secondary" type="button" id="togglePass"
                                title="Mostrar/ocultar">
                            <i class="bi bi-eye" id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary py-2" style="background-color:#27BB91; border:none; color: #090e1a; font-weight: 600">
                        Iniciar sesión
                    </button>
                </div>
            </form>

            <hr class="my-4">

            <p class="text-center text-muted-foreground small mb-0">
                ¿No tienes cuenta?
                <a href="${pageContext.request.contextPath}/registro" class="fw-semibold"style="color:#34da8d">
                    Regístrate gratis
                </a>
            </p>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            document.getElementById('togglePass').addEventListener('click', function () {
                const input = document.getElementById('password');
                const icon = document.getElementById('eyeIcon');
                if (input.type === 'password') {
                    input.type = 'text';
                    icon.className = 'bi bi-eye-slash';
                } else {
                    input.type = 'password';
                    icon.className = 'bi bi-eye';
                }
            });
        </script>
    </body>
</html>
