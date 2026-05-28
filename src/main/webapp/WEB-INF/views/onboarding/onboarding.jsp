<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Configura tu perfil — FinanzApp</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Space Grotesk:wght@700;800&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Space+Grotesk:wght@300..700&display=swap" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/onboarding.css"/>
    </head>
    <body>

        <div class="wizard-card">

            <!-- Brand -->
            <a href="${pageContext.request.contextPath}/" class="brand">
                <div class="brand-icon">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.5"
                         stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                    <polyline points="16 7 22 7 22 13"/>
                    </svg>
                </div>
                <span class="brand-text">FinanzApp</span>
            </a>

            <!-- Header -->
            <div class="wizard-header">
                <h2>Cuéntanos sobre ti</h2>
                <p>Esto nos ayuda a calcular tu FinScore inicial</p>
            </div>

            <!-- Barra de progreso -->
            <div class="progress-wrap">
                <div class="progress-info">
                    <span class="progress-step" id="progressLabel">Paso 1 de 6</span>
                    <span class="progress-pct" id="progressPct">17%</span>
                </div>
                <div class="progress-track">
                    <div class="progress-fill" id="progressFill" style="width:17%"></div>
                </div>
                <div class="step-dots" id="dots"></div>
            </div>

            <!-- Error del servidor -->
            <c:if test="${not empty error}">
                <div class="error-box">⚠ ${error}</div>
            </c:if>

            <form method="post"
                  action="${pageContext.request.contextPath}/onboarding"
                  id="wizardForm">

                <!-- PASO 1: Ingresos -->
                <div class="step-panel active" id="step-1">
                    <p class="step-title">¿Cuánto ganas al mes aproximadamente?</p>
                    <p class="step-hint">Usamos rangos para proteger tu privacidad.</p>

                    <label class="option-card">
                        <input type="radio" name="rangoIngreso" value="0-1000" required>
                        <div class="option-text">
                            <strong>Hasta S/ 1,000</strong>
                            <span>Ingreso básico o parcial</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="rangoIngreso" value="1000-3000">
                        <div class="option-text">
                            <strong>S/ 1,000 – S/ 3,000</strong>
                            <span>Ingreso medio</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="rangoIngreso" value="3000-6000">
                        <div class="option-text">
                            <strong>S/ 3,000 – S/ 6,000</strong>
                            <span>Ingreso medio-alto</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="rangoIngreso" value="6000+">
                        <div class="option-text">
                            <strong>Más de S/ 6,000</strong>
                            <span>Ingreso alto</span>
                        </div>
                    </label>
                </div>

                <!-- PASO 2: Deudas -->
                <div class="step-panel" id="step-2">
                    <p class="step-title">¿Tienes deudas activas?</p>
                    <p class="step-hint">Tarjetas de crédito, préstamos, créditos vehiculares, etc.</p>

                    <label class="option-card">
                        <input type="radio" name="tieneDeudas" value="no" required>
                        <div class="option-text">
                            <strong>No tengo deudas</strong>
                            <span>Estoy libre de deudas</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="tieneDeudas" value="si">
                        <div class="option-text">
                            <strong>Sí, tengo deudas</strong>
                            <span>Una o más deudas activas</span>
                        </div>
                    </label>
                </div>

                <!-- PASO 3: Ahorro -->
                <div class="step-panel" id="step-3">
                    <p class="step-title">¿Ahorras dinero mensualmente?</p>
                    <p class="step-hint">Cualquier cantidad cuenta, por pequeña que sea.</p>

                    <label class="option-card">
                        <input type="radio" name="ahorraMes" value="siempre" required>
                        <div class="option-text">
                            <strong>Sí, siempre</strong>
                            <span>Tengo un ahorro fijo cada mes</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="ahorraMes" value="a_veces">
                        <div class="option-text">
                            <strong>A veces</strong>
                            <span>Cuando me sobra dinero</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="ahorraMes" value="nunca">
                        <div class="option-text">
                            <strong>Nunca</strong>
                            <span>No logro ahorrar</span>
                        </div>
                    </label>
                </div>

                <!-- PASO 4: Presupuesto -->
                <div class="step-panel" id="step-4">
                    <p class="step-title">¿Llevas un presupuesto mensual?</p>
                    <p class="step-hint">Registras tus ingresos y gastos de alguna forma.</p>

                    <label class="option-card">
                        <input type="radio" name="tienePresupuesto" value="si" required>
                        <div class="option-text">
                            <strong>Sí</strong>
                            <span>Uso una app, hoja de cálculo o cuaderno</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="tienePresupuesto" value="no">
                        <div class="option-text">
                            <strong>No</strong>
                            <span>Llevo el control solo en mi cabeza</span>
                        </div>
                    </label>
                </div>

                <!-- PASO 5: Fondo de emergencia -->
                <div class="step-panel" id="step-5">
                    <p class="step-title">¿Tienes un fondo de emergencia?</p>
                    <p class="step-hint">Ahorros para cubrir gastos imprevistos (ideal: 3–6 meses de gastos).</p>

                    <label class="option-card">
                        <input type="radio" name="tieneFondoEmergencia" value="si" required>
                        <div class="option-text">
                            <strong>Sí</strong>
                            <span>Tengo ahorros para emergencias</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="tieneFondoEmergencia" value="parcialmente">
                        <div class="option-text">
                            <strong>Parcialmente</strong>
                            <span>Tengo algo, pero no es suficiente</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="tieneFondoEmergencia" value="no">
                        <div class="option-text">
                            <strong>No</strong>
                            <span>No tengo nada guardado para emergencias</span>
                        </div>
                    </label>
                </div>

                <!-- PASO 6: Meta principal -->
                <div class="step-panel" id="step-6">
                    <p class="step-title">¿Cuál es tu meta financiera principal?</p>
                    <p class="step-hint">Personalizaremos tu experiencia según tu objetivo.</p>

                    <label class="option-card">
                        <input type="radio" name="metaPrincipal" value="pagar_deudas" required>
                        <div class="option-text">
                            <strong>Pagar mis deudas</strong>
                            <span>Quiero liberarme de las deudas</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="metaPrincipal" value="ahorrar">
                        <div class="option-text">
                            <strong>Ahorrar más</strong>
                            <span>Quiero construir un colchón financiero</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="metaPrincipal" value="invertir">
                        <div class="option-text">
                            <strong>Empezar a invertir</strong>
                            <span>Quiero hacer crecer mi dinero</span>
                        </div>
                    </label>
                    <label class="option-card">
                        <input type="radio" name="metaPrincipal" value="entender">
                        <div class="option-text">
                            <strong>Entender mis finanzas</strong>
                            <span>Quiero aprender desde cero</span>
                        </div>
                    </label>
                </div>

                <!-- Botones de navegación -->
                <div class="nav-btns">
                    <button type="button" class="btn-back" id="btnAnterior"
                            onclick="cambiarPaso(-1)" style="display:none">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                             stroke="currentColor" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <line x1="19" y1="12" x2="5" y2="12"/>
                        <polyline points="12 19 5 12 12 5"/>
                        </svg>
                        Anterior
                    </button>

                    <button type="button" class="btn-next" id="btnSiguiente"
                            onclick="cambiarPaso(1)">
                        Siguiente
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                             stroke="currentColor" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <line x1="5" y1="12" x2="19" y2="12"/>
                        <polyline points="12 5 19 12 12 19"/>
                        </svg>
                    </button>

                    <button type="submit" class="btn-finish" id="btnFinalizar"
                            style="display:none">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                             stroke="currentColor" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12"/>
                        </svg>
                        Ver mi FinScore
                    </button>
                </div>

            </form>
        </div>

        <script>
            const TOTAL = 6;
            let paso = 1;

            function renderProgress() {
                const pct = Math.round((paso / TOTAL) * 100);

                document.getElementById('progressLabel').textContent = `Paso ${paso} de ${TOTAL}`;
                document.getElementById('progressPct').textContent = pct + '%';
                document.getElementById('progressFill').style.width = pct + '%';

                // Dots
                const cont = document.getElementById('dots');
                cont.innerHTML = '';
                for (let i = 1; i <= TOTAL; i++) {
                    const d = document.createElement('div');
                    d.className = 'step-dot' +
                            (i < paso ? ' done' : i === paso ? ' current' : '');
                    cont.appendChild(d);
                }
            }

            function cambiarPaso(dir) {
                if (dir > 0) {
                    const inputs = document.querySelectorAll('#step-' + paso + ' input[type=radio]');
                    const marcado = Array.from(inputs).some(i => i.checked);

                    document.getElementById('alertReq')?.remove();

                    if (!marcado) {
                        const alerta = document.createElement('div');
                        alerta.id = 'alertReq';
                        alerta.className = 'alert-req';
                        alerta.innerHTML = `
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5"
                                 stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"/>
                                <line x1="12" y1="8" x2="12" y2="12"/>
                                <line x1="12" y1="16" x2="12.01" y2="16"/>
                            </svg>
                            Por favor selecciona una opción para continuar.`;
                        document.getElementById('step-' + paso).insertBefore(
                                alerta,
                                document.getElementById('step-' + paso).firstChild
                                );
                        return;
                    }
                }

                document.getElementById('alertReq')?.remove();
                document.getElementById('step-' + paso).classList.remove('active');
                paso = Math.max(1, Math.min(TOTAL, paso + dir));
                document.getElementById('step-' + paso).classList.add('active');

                document.getElementById('btnAnterior').style.display = paso > 1 ? '' : 'none';
                document.getElementById('btnSiguiente').style.display = paso < TOTAL ? '' : 'none';
                document.getElementById('btnFinalizar').style.display = paso === TOTAL ? '' : 'none';

                renderProgress();
            }

            // Clicar la tarjeta selecciona el radio y aplica estilo
            document.querySelectorAll('.option-card').forEach(card => {
                card.addEventListener('click', function () {
                    const radio = this.querySelector('input[type=radio]');
                    radio.checked = true;
                    // Desmarcar hermanas
                    document.querySelectorAll(`input[name="${radio.name}"]`).forEach(r => {
                        r.closest('.option-card').classList.remove('selected');
                    });
                    this.classList.add('selected');
                });
            });

            renderProgress();
        </script>
    </body>
</html>
