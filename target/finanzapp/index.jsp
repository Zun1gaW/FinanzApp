<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>FinanzApp — Tu salud financiera, gamificada</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,400;0,9..40,500;0,9..40,600;1,9..40,400&family=Syne:wght@700;800&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Space+Grotesk:wght@300..700&display=swap" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="css/index.css"/>
    </head>
    <body>

        <!-- NAVBAR -->
        <nav class="navbar">
            <div class="container">
                <a href="#" class="nav-logo">
                    <div class="nav-logo-icon">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                             stroke="currentColor" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                        <polyline points="16 7 22 7 22 13"/>
                        </svg>
                    </div>
                    <span class="nav-logo-text">FinanzApp</span>
                </a>

                <div class="nav-links">
                    <a href="#como-funciona">¿Cómo funciona?</a>
                    <a href="#simuladores">Simuladores</a>
                    <a href="${pageContext.request.contextPath}/blog">Blog</a>
                </div>

                <div class="nav-auth">
                    <a href="${pageContext.request.contextPath}/login">Iniciar sesión</a>
                    <a href="${pageContext.request.contextPath}/registro" class="btn-primary">Registrarse</a>
                </div>

                <button class="nav-mobile-toggle" onclick="toggleMenu()" aria-label="Menú">
                    <svg id="menu-icon" width="22" height="22" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="3" y1="6" x2="21" y2="6"/>
                    <line x1="3" y1="12" x2="21" y2="12"/>
                    <line x1="3" y1="18" x2="21" y2="18"/>
                    </svg>
                </button>
            </div>
        </nav>

        <div class="nav-mobile-menu" id="mobileMenu">
            <a href="#como-funciona" onclick="toggleMenu()">¿Cómo funciona?</a>
            <a href="#simuladores" onclick="toggleMenu()">Simuladores</a>
            <a href="${pageContext.request.contextPath}/blog">Blog</a>
            <div class="mobile-btns" style="margin-top:.75rem">
                <a href="${pageContext.request.contextPath}/login" class="btn-secondary" style="flex:1;text-align:center">Iniciar sesión</a>
                <a href="${pageContext.request.contextPath}/registro" class="btn-primary" style="flex:1;justify-content:center">Registrarse</a>
            </div>
        </div>

        <!-- HERO -->
        <section class="hero">
            <div class="hero-glow-1"></div>
            <div class="hero-glow-2"></div>
            <div class="hero-glow-3"></div>

            <div class="container">
                <!-- Texto izquierdo -->
                <div class="hero-left">
                    <div class="hero-badge">
                        <span class="pulse"></span>
                        Educación financiera gamificada
                    </div>
                    <h1>
                        Aprende finanzas <span class="grad-text">jugando</span><br>
                        y transforma tu <span class="grad-text-gold">futuro</span>
                    </h1>
                    <p>
                        Construye tu perfil financiero virtual, toma decisiones que impactan
                        tu FinScore y domina conceptos reales de finanzas personales de forma
                        dinámica y entretenida.
                    </p>
                    <div class="hero-btns">
                        <a href="${pageContext.request.contextPath}/registro" class="btn-primary">
                            Comenzar gratis
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <line x1="5" y1="12" x2="19" y2="12"/>
                            <polyline points="12 5 19 12 12 19"/>
                            </svg>
                        </a>
                        <a href="#simuladores" class="btn-secondary">Ver simuladores</a>
                    </div>
                </div>

                <!-- FinScore Card derecha -->
                <div class="hero-right">
                    <div class="score-card-wrap">
                        <div class="score-card-glow"></div>
                        <div class="score-card">
                            <p class="score-label">Tu FinScore</p>
                            <div class="score-number c-green" id="scoreNum">520</div>
                            <div class="score-level c-green" id="scoreLevel">Regular</div>

                            <div class="score-bar-track">
                                <div class="score-bar-fill bar-mid" id="scoreBar" style="width:40%"></div>
                            </div>
                            <div class="score-ticks">
                                <span>300</span><span>550</span><span>700</span><span>850</span>
                            </div>

                            <div class="score-stats">
                                <div class="stat-item">
                                    <div class="stat-label">Ahorro</div>
                                    <div class="stat-val">S/ 2,450</div>
                                    <div class="stat-trend">+12%</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-label">Deuda</div>
                                    <div class="stat-val">S/ 800</div>
                                    <div class="stat-trend" style="color:var(--red)">-8%</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-label">Retos</div>
                                    <div class="stat-val">5 / 7</div>
                                    <div class="stat-trend">71%</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-label">Racha</div>
                                    <div class="stat-val">12 días</div>
                                    <div class="stat-trend">🔥</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- COMO FUNCIONA -->
        <section class="section" id="como-funciona">
            <div class="container">
                <div class="section-title fade-up">
                    <h2>¿Cómo funciona <span class="grad-text">FinanzApp</span>?</h2>
                    <p>Tres pilares que transforman la educación financiera en una experiencia adictiva</p>
                </div>

                <div class="how-grid">
                    <div class="how-card fade-up">
                        <span class="how-num">1</span>
                        <div class="how-icon icon-green">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <path d="M3 3v16a2 2 0 0 0 2 2h16"/>
                            <path d="M18 17V9"/><path d="M13 17V5"/><path d="M8 17v-3"/>
                            </svg>
                        </div>
                        <h3>Simula</h3>
                        <p>Usa simuladores de crédito, ahorro, deudas y presupuesto para experimentar sin riesgo real.</p>
                    </div>

                    <div class="how-card fade-up" style="transition-delay:.1s">
                        <span class="how-num">2</span>
                        <div class="how-icon icon-gold">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <path d="M12 7v14"/>
                            <path d="M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z"/>
                            </svg>
                        </div>
                        <h3>Aprende</h3>
                        <p>Lee artículos, completa quizzes y desbloquea logros mientras dominas conceptos financieros reales.</p>
                    </div>

                    <div class="how-card fade-up" style="transition-delay:.2s">
                        <span class="how-num">3</span>
                        <div class="how-icon icon-green">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                            <polyline points="16 7 22 7 22 13"/>
                            </svg>
                        </div>
                        <h3>Mejora</h3>
                        <p>Observa cómo tu FinScore sube con cada buena decisión. Compite en el ranking y construye tu historia.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- SIMULADORES-->
        <section class="section sims-bg" id="simuladores">
            <div class="container">
                <div class="section-title fade-up">
                    <h2>Simuladores <span class="grad-text">interactivos</span></h2>
                    <p>Experimenta con escenarios financieros reales. Cada simulación afecta tu FinScore.</p>
                </div>

                <!-- Tabs -->
                <div class="sim-tabs fade-up">
                    <button class="sim-tab active" onclick="setTab('credito', this)">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/>
                        </svg>
                        Crédito
                    </button>
                    <button class="sim-tab" onclick="setTab('ahorro', this)">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M19 5c-1.5 0-2.8 1.4-3 2-3.5-1.5-11-.3-11 5 0 1.8 0 3 2 4.5V20h4v-2h3v2h4v-4c1-.5 1.7-1 2-2h2v-4h-2c0-1-.5-1.5-1-2V5z"/>
                        </svg>
                        Ahorro
                    </button>
                    <button class="sim-tab" onclick="setTab('deudas', this)">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="16" height="20" x="4" y="2" rx="2"/><line x1="8" y1="10" x2="16" y2="10"/><line x1="8" y1="14" x2="16" y2="14"/><line x1="8" y1="18" x2="12" y2="18"/>
                        </svg>
                        Deudas
                    </button>
                    <button class="sim-tab" onclick="setTab('presupuesto', this)">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 12V7H5a2 2 0 0 1 0-4h14v4"/><path d="M3 5v14a2 2 0 0 0 2 2h16v-5"/><path d="M18 12a2 2 0 0 0 0 4h4v-4z"/>
                        </svg>
                        Presupuesto
                    </button>
                </div>

                <!-- Panel del simulador activo -->
                <div class="sim-panel fade-up">
                    <div class="sim-card" id="simPanel">
                        <div class="sim-card-header">
                            <svg id="simIcon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/>
                            </svg>
                            <h3 id="simTitle">Simulador de Crédito</h3>
                        </div>
                        <p id="simDesc">Calcula tu cuota mensual y ve el impacto en tu FinScore</p>

                        <div class="sim-fields" id="simFields">
                            <div>
                                <label>Monto (S/)</label>
                                <input type="number" id="f1" value="10000" oninput="simCalc()">
                            </div>
                            <div>
                                <label>Plazo (meses)</label>
                                <input type="number" id="f2" value="24" oninput="simCalc()">
                            </div>
                            <div>
                                <label>Tasa anual (%)</label>
                                <input type="number" id="f3" value="18" oninput="simCalc()">
                            </div>
                        </div>

                        <div class="sim-result">
                            <div>
                                <div class="sim-result-label">Impacto en FinScore</div>
                                <span class="sim-result-val" id="simScore">+15 pts</span>
                            </div>
                            <div>
                                <div class="sim-result-label" id="simResLabel">Cuota mensual</div>
                                <span class="sim-result-val" id="simResVal" style="color:var(--fg)">—</span>
                            </div>
                            <button class="btn-primary" onclick="simCalc()">Simular →</button>
                        </div>
                        <p class="sim-footer">
                            <a href="${pageContext.request.contextPath}/registro">Regístrate gratis</a>
                            para guardar tus simulaciones y ganar puntos
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <!-- TESTIMONIOS -->
        <section class="section">
            <div class="container">
                <div class="section-title fade-up">
                    <h2>Historias de <span class="grad-text-gold">éxito</span></h2>
                    <p>Usuarios reales transformando su relación con el dinero</p>
                </div>

                <div class="test-grid">
                    <div class="test-card fade-up">
                        <div class="stars">★★★★★</div>
                        <p class="test-text">"Antes no entendía nada de crédito. Con FinanzApp aprendí a simular préstamos y ahora tengo un plan real para mi primera tarjeta de crédito."</p>
                        <div class="test-footer">
                            <div class="test-avatar-row">
                                <div class="test-avatar">MG</div>
                                <div>
                                    <div class="test-name">María G.</div>
                                    <div class="test-role">Estudiante universitaria</div>
                                </div>
                            </div>
                            <div>
                                <div class="test-score-label">FinScore</div>
                                <div class="test-score-val">720</div>
                            </div>
                        </div>
                    </div>

                    <div class="test-card fade-up" style="transition-delay:.1s">
                        <div class="stars">★★★★★</div>
                        <p class="test-text">"Los retos semanales me motivaron a crear un presupuesto por primera vez. Mi FinScore subió de 450 a 785 en 3 meses."</p>
                        <div class="test-footer">
                            <div class="test-avatar-row">
                                <div class="test-avatar">CR</div>
                                <div>
                                    <div class="test-name">Carlos R.</div>
                                    <div class="test-role">Profesional independiente</div>
                                </div>
                            </div>
                            <div>
                                <div class="test-score-label">FinScore</div>
                                <div class="test-score-val">785</div>
                            </div>
                        </div>
                    </div>

                    <div class="test-card fade-up" style="transition-delay:.2s">
                        <div class="stars">★★★★★</div>
                        <p class="test-text">"El modo Historia de Vida me abrió los ojos. Pude ver cómo mis decisiones de ahorro impactarían mi futuro a 5 años."</p>
                        <div class="test-footer">
                            <div class="test-avatar-row">
                                <div class="test-avatar">AL</div>
                                <div>
                                    <div class="test-name">Ana L.</div>
                                    <div class="test-role">Emprendedora</div>
                                </div>
                            </div>
                            <div>
                                <div class="test-score-label">FinScore</div>
                                <div class="test-score-val">695</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA -->
        <section class="section">
            <div class="container">
                <div class="cta-wrap fade-up">
                    <div class="cta-glow"></div>
                    <div class="cta-inner">
                        <div class="cta-badge">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
                            </svg>
                            100% gratuito
                        </div>
                        <h2>
                            Tu futuro financiero empieza con
                            <span class="grad-text">una decisión</span>
                        </h2>
                        <p>
                            Únete a miles de personas que ya están transformando su relación
                            con el dinero. Sin tarjeta de crédito, sin compromisos.
                        </p>
                        <a href="${pageContext.request.contextPath}/registro" class="btn-primary">
                            Crear mi cuenta gratis
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2.5"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <line x1="5" y1="12" x2="19" y2="12"/>
                            <polyline points="12 5 19 12 12 19"/>
                            </svg>
                        </a>
                        <p class="cta-fine">Registro en 30 segundos · Sin spam · Sin datos bancarios</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- FOOTER -->
        <footer class="footer">
            <div class="container">
                <a href="#" class="footer-logo">
                    <div class="footer-logo-icon">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                             stroke="#0A0F1C" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                        <polyline points="16 7 22 7 22 13"/>
                        </svg>
                    </div>
                    <span class="footer-logo-text">FinanzApp</span>
                </a>

                <div class="footer-links">
                    <a href="#">Términos</a>
                    <a href="#">Privacidad</a>
                    <a href="#">Contacto</a>
                    <a href="${pageContext.request.contextPath}/blog">Blog</a>
                </div>

                <p class="footer-copy">© 2026 FinanzApp. Educación financiera para todos.</p>
            </div>
        </footer>

        <script>
            /* FINSCORE ANIMADO */
            let score = 520;
            let dir = 'up';

            function getColor(s) {
                if (s >= 700)
                    return 'c-green';
                if (s >= 550)
                    return 'c-gold';
                return 'c-red';
            }
            function getBar(s) {
                if (s >= 700)
                    return 'bar-high';
                if (s >= 550)
                    return 'bar-mid';
                return 'bar-low';
            }
            function getLabel(s) {
                if (s >= 750)
                    return 'Excelente';
                if (s >= 700)
                    return 'Muy bueno';
                if (s >= 650)
                    return 'Bueno';
                if (s >= 550)
                    return 'Regular';
                if (s >= 450)
                    return 'Bajo';
                return 'Muy bajo';
            }

            setInterval(() => {
                const change = Math.floor(Math.random() * 30) + 5;
                if (score >= 780)
                    dir = 'down';
                if (score <= 400)
                    dir = 'up';

                if (dir === 'up')
                    score = Math.random() > .2 ? score + change : (dir = 'down', score - change);
                else
                    score = Math.random() > .3 ? score - change : (dir = 'up', score + change);

                score = Math.max(300, Math.min(850, score));

                const numEl = document.getElementById('scoreNum');
                const lvlEl = document.getElementById('scoreLevel');
                const barEl = document.getElementById('scoreBar');
                const pct = ((score - 300) / 550 * 100).toFixed(1);
                const col = getColor(score);

                numEl.textContent = score;
                numEl.className = 'score-number ' + col;
                lvlEl.textContent = getLabel(score);
                lvlEl.className = 'score-level ' + col;
                barEl.style.width = pct + '%';
                barEl.className = 'score-bar-fill ' + getBar(score);
            }, 1800);

            /* SIMULADOR TABS */
            const SIM_DATA = {
                credito: {
                    title: 'Simulador de Crédito',
                    desc: 'Calcula tu cuota mensual y ve el impacto en tu FinScore',
                    fields: ['Monto (S/)', 'Plazo (meses)', 'Tasa anual (%)'],
                    vals: ['10000', '24', '18'],
                    resLabel: 'Cuota mensual',
                    calc(f1, f2, f3) {
                        const m = parseFloat(f1), n = parseInt(f2), r = parseFloat(f3) / 100 / 12;
                        if (!m || !n)
                            return '—';
                        const cuota = r === 0 ? m / n : m * (r * Math.pow(1 + r, n)) / (Math.pow(1 + r, n) - 1);
                        return 'S/ ' + cuota.toLocaleString('es-PE', {minimumFractionDigits: 2, maximumFractionDigits: 2});
                    }
                },
                ahorro: {
                    title: 'Simulador de Ahorro',
                    desc: 'Visualiza el poder del interés compuesto a largo plazo',
                    fields: ['Ahorro mensual (S/)', 'Tasa anual (%)', 'Años'],
                    vals: ['500', '8', '10'],
                    resLabel: 'Total acumulado',
                    calc(f1, f2, f3) {
                        const pmt = parseFloat(f1), r = parseFloat(f2) / 100 / 12, n = parseInt(f3) * 12;
                        if (!pmt || !n)
                            return '—';
                        const total = r === 0 ? pmt * n : pmt * ((Math.pow(1 + r, n) - 1) / r);
                        return 'S/ ' + total.toLocaleString('es-PE', {minimumFractionDigits: 0, maximumFractionDigits: 0});
                    }
                },
                deudas: {
                    title: 'Simulador de Deudas',
                    desc: 'Compara bola de nieve vs avalancha para pagar deudas',
                    fields: ['Deuda total (S/)', 'Tasa promedio (%)', 'Pago mensual (S/)'],
                    vals: ['15000', '22', '800'],
                    resLabel: 'Meses para liquidar',
                    calc(f1, f2, f3) {
                        const d = parseFloat(f1), r = parseFloat(f2) / 100 / 12, pago = parseFloat(f3);
                        if (!d || !pago || pago <= d * r)
                            return '—';
                        const meses = Math.ceil(Math.log(pago / (pago - d * r)) / Math.log(1 + r));
                        return meses + ' meses';
                    }
                },
                presupuesto: {
                    title: 'Simulador de Presupuesto',
                    desc: 'Organiza tus ingresos y gastos con análisis en tiempo real',
                    fields: ['Ingresos (S/)', 'Gastos fijos (S/)', 'Gastos variables (S/)'],
                    vals: ['4000', '2000', '1200'],
                    resLabel: 'Saldo disponible',
                    calc(f1, f2, f3) {
                        const ing = parseFloat(f1) || 0, fijo = parseFloat(f2) || 0, vari = parseFloat(f3) || 0;
                        const saldo = ing - fijo - vari;
                        const color = saldo >= 0 ? 'var(--primary)' : 'var(--red)';
                        document.getElementById('simResVal').style.color = color;
                        return 'S/ ' + saldo.toLocaleString('es-PE', {minimumFractionDigits: 2, maximumFractionDigits: 2});
                    }
                }
            };

            let currentTab = 'credito';

            function setTab(id, btn) {
                document.querySelectorAll('.sim-tab').forEach(t => t.classList.remove('active'));
                btn.classList.add('active');
                currentTab = id;

                const d = SIM_DATA[id];
                document.getElementById('simTitle').textContent = d.title;
                document.getElementById('simDesc').textContent = d.desc;
                document.getElementById('simResLabel').textContent = d.resLabel;
                document.getElementById('simResVal').textContent = '—';
                document.getElementById('simResVal').style.color = 'var(--fg)';

                let htmlResultado = '';
    
                for (let i = 0; i < d.fields.length; i++) {
                    const labelTexto = d.fields[i];
                    const inputId = 'f' + (i + 1);
                    const valorPorDefecto = d.vals[i] || '';

                    htmlResultado += '<div>' +
                        '<label for="' + inputId + '">' + labelTexto + '</label>' +
                        '<input type="number" id="' + inputId + '" value="' + valorPorDefecto + '" oninput="simCalc()">' +
                    '</div>';
                }

                document.getElementById('simFields').innerHTML = htmlResultado;

                simCalc();
            }

            function simCalc() {
                const d = SIM_DATA[currentTab];
                const f1 = document.getElementById('f1')?.value || '';
                const f2 = document.getElementById('f2')?.value || '';
                const f3 = document.getElementById('f3')?.value || '';
                document.getElementById('simResVal').textContent = d.calc(f1, f2, f3);
            }

            // Calcular al cargar
            simCalc();

            /* MOBILE MENU */
            function toggleMenu() {
                document.getElementById('mobileMenu').classList.toggle('open');
            }

            /* SCROLL FADE-UP */
            const obs = new IntersectionObserver((entries) => {
                entries.forEach(e => {
                    if (e.isIntersecting)
                        e.target.classList.add('visible');
                });
            }, {threshold: 0.12});
            document.querySelectorAll('.fade-up').forEach(el => obs.observe(el));
        </script>

    </body>
</html>
