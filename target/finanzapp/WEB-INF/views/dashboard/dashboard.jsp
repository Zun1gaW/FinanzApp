<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"  %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard — FinanzApp</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Space Grotesk:wght@700;800&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Space+Grotesk:wght@300..700&display=swap" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/dashboard.css"/>
    </head>
    <body>

        <!-- SIDEBAR -->
        <aside class="sidebar">
            <a href="${pageContext.request.contextPath}/dashboard" class="sidebar-logo">
                <div class="sidebar-logo-icon">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.5"
                         stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                    <polyline points="16 7 22 7 22 13"/>
                    </svg>
                </div>
                <span class="sidebar-logo-text">FinanzApp</span>
            </a>

            <nav class="nav-list">
                <a href="${pageContext.request.contextPath}/dashboard" class="nav-item active">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    </svg>
                    Dashboard
                </a>
                <a href="${pageContext.request.contextPath}/simuladores/credito" class="nav-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <rect width="20" height="14" x="2" y="5" rx="2"/>
                    <line x1="2" y1="10" x2="22" y2="10"/>
                    </svg>
                    Simuladores
                </a>
                <a href="${pageContext.request.contextPath}/blog" class="nav-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 7v14"/>
                    <path d="M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z"/>
                    </svg>
                    Blog
                </a>
                <a href="#" class="nav-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="8" r="6"/>
                    <path d="M15.477 12.89 17 22l-5-3-5 3 1.523-9.11"/>
                    </svg>
                    Retos
                </a>
                <a href="#" class="nav-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                    </svg>
                    Perfil
                </a>
            </nav>

            <div class="sidebar-footer">
                <div class="sidebar-user">
                    <div class="sidebar-avatar" id="sidebarAvatar">??</div>
                    <div>
                        <div class="sidebar-user-name" id="sidebarName">${usuario.nombreMostrar}</div>
                        <div class="sidebar-user-email">${usuario.email}</div>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/logout"
                   class="logout-btn" onclick="event.stopPropagation()">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2"
                         stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                    <polyline points="16 17 21 12 16 7"/>
                    <line x1="21" y1="12" x2="9" y2="12"/>
                    </svg>
                    Cerrar sesión
                </a>
            </div>
        </aside>

        <!-- MOBILE HEADER -->
        <div class="mobile-header">
            <a href="${pageContext.request.contextPath}/dashboard" class="mobile-logo">
                <div class="mobile-logo-icon">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.5"
                         stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                    <polyline points="16 7 22 7 22 13"/>
                    </svg>
                </div>
                <span class="mobile-logo-text">FinanzApp</span>
            </a>
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                 stroke="#7A8BA3" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round">
            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
            <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
            </svg>
        </div>

        <!-- MAIN -->
        <main class="main">
            <div class="inner">

                <!-- Welcome -->
                <h1 class="welcome-title">¡Hola, <span id="welcomeName">${usuario.nombreMostrar}</span>! 👋</h1>
                <p class="welcome-sub">Aquí está el resumen de tu salud financiera.</p>

                <!-- Banner bienvenida onboarding -->
                <c:if test="${bienvenida}">
                    <div style="display:flex;align-items:center;gap:12px;background:rgba(54,211,153,.08);
                         border:1px solid rgba(54,211,153,.2);border-radius:12px;
                         padding:.9rem 1.25rem;margin-bottom:1.25rem;font-size:.875rem;"
                         id="welcomeBanner">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                             stroke="#36D399" stroke-width="2.5"
                             stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12"/>
                        </svg>
                        <span>¡Bienvenido! Tu FinScore inicial es
                            <strong style="color:var(--primary)">${puntaje}</strong>
                            — nivel <strong style="color:var(--primary)">${nivel}</strong>.
                        </span>
                        <button onclick="document.getElementById('welcomeBanner').remove()"
                                style="margin-left:auto;background:none;border:none;
                                color:var(--muted-fg);cursor:pointer;font-size:1rem">✕</button>
                    </div>
                </c:if>

                <!-- FinScore Card -->
                <div class="finscore-card">
                    <div class="finscore-inner">

                        <!-- Izquierda: número + barra + racha -->
                        <div class="finscore-left">
                            <div class="finscore-lbl">Tu FinScore</div>
                            <div class="finscore-row">
                                <div class="finscore-num nivel-${colorNivel}" id="scoreNum">0</div>
                                <div class="finscore-delta">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                         stroke="currentColor" stroke-width="2.5"
                                         stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="18 15 12 9 6 15"/>
                                    </svg>
                                    +32 esta semana
                                </div>
                            </div>
                            <div class="bar-labels">
                                <span>300</span>
                                <span class="lv">${nivel}</span>
                                <span>850</span>
                            </div>
                            <div class="bar-track">
                                <div class="bar-fill" id="scoreBar" style="width:0%"></div>
                            </div>
                            <div class="streak-row">
                                <span class="fire">🔥</span>
                                <span class="lbl">Racha:</span>
                                <span class="val">${usuario.rachaActual} días</span>
                            </div>
                        </div>

                        <!-- Derecha: gráfica -->
                        <div class="finscore-chart">
                            <div class="chart-lbl">Evolución — últimos 30 días</div>
                            <canvas id="sparkline" height="90"></canvas>
                        </div>
                    </div>
                </div>

                <!-- Alertas -->
                <div class="alerts">
                    <div class="alert-item">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                             stroke="currentColor" stroke-width="2"
                             stroke-linecap="round" stroke-linejoin="round">
                        <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
                        <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
                        </svg>
                        Tu ratio de deuda está en 45%. Lo ideal es menos del 30%.
                    </div>
                    <c:if test="${usuario.rachaActual >= 3}">
                        <div class="alert-item">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
                            <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
                            </svg>
                            ¡Llevas ${usuario.rachaActual} días de racha activa! Sigue así.
                        </div>
                    </c:if>
                </div>

                <!-- Métricas -->
                <div class="metrics-grid" style="margin-bottom:1.25rem">
                    <div class="metric-card">
                        <div class="metric-top">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <rect width="20" height="14" x="2" y="5" rx="2"/>
                            <line x1="2" y1="10" x2="22" y2="10"/>
                            </svg>
                            <span class="metric-change change-pos">
                                <svg width="11" height="11" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2.5"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                                <polyline points="16 7 22 7 22 13"/>
                                </svg>
                                -12%
                            </span>
                        </div>
                        <div class="metric-val">S/ 4,200</div>
                        <div class="metric-lbl">Deuda total</div>
                    </div>
                    <div class="metric-card">
                        <div class="metric-top">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <path d="M19 5c-1.5 0-2.8 1.4-3 2-3.5-1.5-11-.3-11 5 0 1.8 0 3 2 4.5V20h4v-2h3v2h4v-4c1-.5 1.7-1 2-2h2v-4h-2c0-1-.5-1.5-1-2V5z"/>
                            </svg>
                            <span class="metric-change change-pos">
                                <svg width="11" height="11" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2.5"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/>
                                <polyline points="16 7 22 7 22 13"/>
                                </svg>
                                +18%
                            </span>
                        </div>
                        <div class="metric-val">S/ 2,850</div>
                        <div class="metric-lbl">Ahorro acumulado</div>
                    </div>
                    <div class="metric-card">
                        <div class="metric-top">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
                            <line x1="3" y1="6" x2="21" y2="6"/>
                            <path d="M16 10a4 4 0 0 1-8 0"/>
                            </svg>
                            <span class="metric-change change-neg">
                                <svg width="11" height="11" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2.5"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="22 17 13.5 8.5 8.5 13.5 2 7"/>
                                <polyline points="16 17 22 17 22 11"/>
                                </svg>
                                +5%
                            </span>
                        </div>
                        <div class="metric-val">S/ 1,430</div>
                        <div class="metric-lbl">Gastos del mes</div>
                    </div>
                    <div class="metric-card">
                        <div class="metric-top">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                 stroke="currentColor" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"/>
                            <polyline points="12 6 12 12 16 14"/>
                            </svg>
                            <span class="metric-change change-pos">57%</span>
                        </div>
                        <div class="metric-val">S/ 5,000</div>
                        <div class="metric-lbl">Meta activa</div>
                    </div>
                </div>

                <!-- Retos + Logros -->
                <div class="two-col">

                    <!-- Retos semanales -->
                    <div class="panel">
                        <div class="panel-header">
                            <div class="panel-title">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <rect width="18" height="18" x="3" y="3" rx="2"/>
                                <path d="m9 12 2 2 4-4"/>
                                </svg>
                                Retos de la semana
                            </div>
                            <a href="#" class="panel-link">
                                Ver todos
                                <svg width="11" height="11" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2.5"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <line x1="5" y1="12" x2="19" y2="12"/>
                                <polyline points="12 5 19 12 12 19"/>
                                </svg>
                            </a>
                        </div>
                        <div class="challenge-list">
                            <div class="challenge-item">
                                <div class="challenge-top">
                                    <span class="challenge-name done">Crea tu presupuesto del mes</span>
                                    <span class="challenge-pts">+15 pts</span>
                                </div>
                                <div class="prog-track"><div class="prog-fill" style="width:100%"></div></div>
                            </div>
                            <div class="challenge-item">
                                <div class="challenge-top">
                                    <span class="challenge-name">Lee 2 artículos sobre crédito</span>
                                    <span class="challenge-pts">+10 pts</span>
                                </div>
                                <div class="prog-track"><div class="prog-fill" style="width:50%"></div></div>
                            </div>
                            <div class="challenge-item">
                                <div class="challenge-top">
                                    <span class="challenge-name">Simula pagar tu deuda más cara</span>
                                    <span class="challenge-pts">+12 pts</span>
                                </div>
                                <div class="prog-track"><div class="prog-fill" style="width:0%"></div></div>
                            </div>
                        </div>
                    </div>

                    <!-- Logros -->
                    <div class="panel">
                        <div class="panel-header">
                            <div class="panel-title">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                     stroke="var(--gold)" stroke-width="2"
                                     stroke-linecap="round" stroke-linejoin="round"
                                     class="gold">
                                <circle cx="12" cy="8" r="6"/>
                                <path d="M15.477 12.89 17 22l-5-3-5 3 1.523-9.11"/>
                                </svg>
                                Logros
                            </div>
                            <a href="#" class="panel-link">
                                Ver todos
                                <svg width="11" height="11" viewBox="0 0 24 24" fill="none"
                                     stroke="currentColor" stroke-width="2.5"
                                     stroke-linecap="round" stroke-linejoin="round">
                                <line x1="5" y1="12" x2="19" y2="12"/>
                                <polyline points="12 5 19 12 12 19"/>
                                </svg>
                            </a>
                        </div>
                        <div class="achiev-grid">
                            <div class="achiev-item unlocked">
                                <span class="achiev-icon">🎯</span>
                                <div class="achiev-name">Primer paso</div>
                                <div class="achiev-desc">Completar onboarding</div>
                            </div>
                            <div class="achiev-item unlocked">
                                <span class="achiev-icon">📋</span>
                                <div class="achiev-name">Presupuestado</div>
                                <div class="achiev-desc">Crear primer presupuesto</div>
                            </div>
                            <div class="achiev-item unlocked">
                                <span class="achiev-icon">🧠</span>
                                <div class="achiev-name">Estratega</div>
                                <div class="achiev-desc">Usar 4 simuladores</div>
                            </div>
                            <div class="achiev-item locked">
                                <span class="achiev-icon">📚</span>
                                <div class="achiev-name">Lector voraz</div>
                                <div class="achiev-desc">Leer 10 artículos</div>
                            </div>
                            <div class="achiev-item locked">
                                <span class="achiev-icon">🐜</span>
                                <div class="achiev-name">Hormiga</div>
                                <div class="achiev-desc">Ahorrar 3 meses</div>
                            </div>
                            <div class="achiev-item locked">
                                <span class="achiev-icon">⭐</span>
                                <div class="achiev-name">FinScore 700</div>
                                <div class="achiev-desc">Alcanzar 700 pts</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Accesos rápidos -->
                <div class="quick-grid">
                    <a href="${pageContext.request.contextPath}/simuladores/credito"
                       class="quick-card green">
                        <span class="quick-emoji">💳</span>
                        <div class="quick-name">Simulador de Crédito</div>
                        <div class="quick-action">Abrir →</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/simuladores/deudas" class="quick-card red">
                        <span class="quick-emoji">📉</span>
                        <div class="quick-name">Simulador de Deudas</div>
                        <div class="quick-action">Abrir →</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/simuladores/ahorros" class="quick-card gold">
                        <span class="quick-emoji">🏦</span>
                        <div class="quick-name">Simulador de Ahorro</div>
                        <div class="quick-action">Abrir →</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/simuladores/presupuesto" class="quick-card blue">
                        <span class="quick-emoji">📊</span>
                        <div class="quick-name">Presupuesto</div>
                        <div class="quick-action">Abrir →</div>
                    </a>
                </div>

            </div><!-- /inner -->
        </main>

        <!-- MOBILE BOTTOM NAV  -->
        <nav class="mobile-bottom-nav">
            <a href="${pageContext.request.contextPath}/dashboard" class="mob-nav-item active">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2"
                     stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="3" width="7" height="7" rx="1"/>
                <rect x="14" y="3" width="7" height="7" rx="1"/>
                <rect x="3" y="14" width="7" height="7" rx="1"/>
                <rect x="14" y="14" width="7" height="7" rx="1"/>
                </svg>
                Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/simuladores/credito" class="mob-nav-item">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2"
                     stroke-linecap="round" stroke-linejoin="round">
                <rect width="20" height="14" x="2" y="5" rx="2"/>
                <line x1="2" y1="10" x2="22" y2="10"/>
                </svg>
                Simuladores
            </a>
            <a href="${pageContext.request.contextPath}/blog" class="mob-nav-item">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2"
                     stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 7v14"/>
                <path d="M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z"/>
                </svg>
                Blog
            </a>
            <a href="#" class="mob-nav-item">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2"
                     stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="8" r="6"/>
                <path d="M15.477 12.89 17 22l-5-3-5 3 1.523-9.11"/>
                </svg>
                Retos
            </a>
            <a href="#" class="mob-nav-item">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                     stroke="currentColor" stroke-width="2"
                     stroke-linecap="round" stroke-linejoin="round">
                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                <circle cx="12" cy="7" r="4"/>
                </svg>
                Perfil
            </a>
        </nav>

        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
        <script>
                    /*  DATOS */
                    const TARGET_SCORE = ${puntaje};
                    const TARGET_PCT = ${porcentaje};
                    const COLOR_NIVEL = '${colorNivel}';
                    const CHART_LABELS = ${chartLabels};
                    const CHART_DATA = ${chartPuntajes};
                    const NOMBRE = '${usuario.nombreMostrar}';

                    /*  INICIALES  */
                    const initials = NOMBRE.length >= 2
                            ? NOMBRE.substring(0, 2).toUpperCase()
                            : NOMBRE.toUpperCase();
                    document.getElementById('sidebarAvatar').textContent = initials;

                    /*  COLOR DEL NIVEL  */
                    const NIVEL_COLORS = {
                        excelente: '#36D399',
                        bueno: '#5ee8b0',
                        regular: '#F5C636',
                        riesgo: '#f87171'
                    };
                    const mainColor = NIVEL_COLORS[COLOR_NIVEL] || '#36D399';

                    /*  ANIMACIÓN FINSCORE  */
                    const duration = 1400;
                    const startTs = performance.now();
                    (function animate(now) {
                        const elapsed = now - startTs;
                        const progress = Math.min(elapsed / duration, 1);
                        const ease = 1 - Math.pow(1 - progress, 3);
                        document.getElementById('scoreNum').textContent = Math.round(ease * TARGET_SCORE);
                        document.getElementById('scoreBar').style.width = (ease * TARGET_PCT) + '%';
                        if (progress < 1)
                            requestAnimationFrame(animate);
                    })(performance.now());

                    /*  CHART.JS SPARKLINE  */
                    const canvas = document.getElementById('sparkline');
                    const ctx = canvas.getContext('2d');

                    if (CHART_DATA.length > 0) {
                        const grad = ctx.createLinearGradient(0, 0, 0, 130);
                        grad.addColorStop(0, mainColor + '33');
                        grad.addColorStop(1, mainColor + '00');

                        new Chart(ctx, {
                            type: 'line',
                            data: {
                                labels: CHART_LABELS,
                                datasets: [{
                                        data: CHART_DATA,
                                        borderColor: mainColor,
                                        backgroundColor: grad,
                                        borderWidth: 2,
                                        pointRadius: CHART_DATA.length <= 12 ? 3 : 0,
                                        pointBackgroundColor: mainColor,
                                        pointBorderColor: 'transparent',
                                        pointHoverRadius: 5,
                                        tension: 0.4,
                                        fill: true,
                                    }]
                            },
                            options: {
                                responsive: true,
                                maintainAspectRatio: true,
                                animation: {duration: 900, easing: 'easeOutCubic'},
                                plugins: {
                                    legend: {display: false},
                                    tooltip: {
                                        backgroundColor: '#131C2B',
                                        borderColor: '#1E2839',
                                        borderWidth: 1,
                                        titleColor: '#7A8BA3',
                                        titleFont: {family: 'DM Sans', size: 11},
                                        bodyColor: '#EAF0F6',
                                        bodyFont: {family: 'Space Grotesk', weight: '700', size: 14},
                                        padding: 10,
                                        displayColors: false,
                                        callbacks: {
                                            title: items => items[0].label,
                                            label: item => ' FinScore: ' + item.raw,
                                        }
                                    }
                                },
                                scales: {
                                    x: {display: false},
                                    y: {
                                        min: 300, max: 850,
                                        grid: {color: 'rgba(30,40,57,.7)', drawBorder: false},
                                        border: {display: false},
                                        ticks: {
                                            color: '#7A8BA3',
                                            font: {size: 10, family: 'DM Sans'},
                                            maxTicksLimit: 4, padding: 6,
                                        }
                                    }
                                }
                            }
                        });
                    } else {
                        canvas.insertAdjacentHTML('afterend',
                                '<p style="font-size:.78rem;color:#7A8BA3;text-align:center;padding:1.5rem 0">' +
                                'La gráfica aparecerá cuando tengas más actividad</p>');
                        canvas.remove();
                    }
        </script>
    </body>
</html>