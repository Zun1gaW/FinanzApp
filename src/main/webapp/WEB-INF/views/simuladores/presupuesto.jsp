<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Simuladores Financieros — FinanzApp</title>

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;700;800&display=swap" rel="stylesheet">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/simuladores.css">

        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    </head>

    <body>

        <!-- NAVBAR -->
        <nav class="navbar">
            <div class="inner">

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

                <div class="nav-links">
                    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/blog">Blog</a>
                    <a href="${pageContext.request.contextPath}/simuladores/credito"
                       class="active">
                        Simuladores
                    </a>
                </div>

            </div>
        </nav>

        <!-- PAGE -->
        <main class="page">

            <!-- HERO -->
            <section class="hero">
                <div class="hero-badge">
                    ✨ Decisiones con datos reales
                </div>

                <h1>
                    Simuladores
                    <span>Financieros</span>
                </h1>

                <p>
                    Experimenta escenarios reales, visualiza el impacto en tu FinScore y aprende haciendo.
                </p>
            </section>

            <!-- TABS -->
            <div class="tabs">

                <a href="${pageContext.request.contextPath}/simuladores/credito"
                   class="tab">
                    Crédito
                </a>

                <a href="${pageContext.request.contextPath}/simuladores/deudas"
                   class="tab">
                    Deudas
                </a>

                <a href="${pageContext.request.contextPath}/simuladores/ahorros"
                   class="tab">
                    Ahorros
                </a>

                <a href="${pageContext.request.contextPath}/simuladores/presupuesto"
                   class="tab active">
                    Presupuesto
                </a>

            </div>

            <!-- GRID -->
            <div class="sim-grid presupuesto-grid">

                <!-- PANEL -->
                <div class="sim-panel">

                    <div class="panel-title">
                        📋 Presupuesto mensual
                    </div>

                    <div class="field">
                        <label>Ingreso mensual</label>

                        <input type="number"
                               id="ingreso"
                               value="5000">
                    </div>

                    <div class="field">
                        <label>
                            Vivienda
                            <span id="viviendaValue">S/ 1200</span>
                        </label>

                        <input type="range"
                               id="vivienda"
                               min="0"
                               max="5000"
                               value="1200">
                    </div>

                    <div class="field">
                        <label>
                            Alimentación
                            <span id="comidaValue">S/ 800</span>
                        </label>

                        <input type="range"
                               id="comida"
                               min="0"
                               max="5000"
                               value="800">
                    </div>

                    <div class="field">
                        <label>
                            Transporte
                            <span id="transporteValue">S/ 400</span>
                        </label>

                        <input type="range"
                               id="transporte"
                               min="0"
                               max="5000"
                               value="400">
                    </div>

                    <div class="field">
                        <label>
                            Entretenimiento
                            <span id="ocioValue">S/ 600</span>
                        </label>

                        <input type="range"
                               id="ocio"
                               min="0"
                               max="5000"
                               value="600">
                    </div>

                    <div class="field">
                        <label>
                            Ahorro
                            <span id="ahorroValue">S/ 1000</span>
                        </label>

                        <input type="range"
                               id="ahorro"
                               min="0"
                               max="5000"
                               value="1000">
                    </div>

                </div>

                <!-- CONTENT -->
                <div class="sim-content">

                    <!-- MÉTRICAS -->
                    <div class="metrics">

                        <div class="metric-card">
                            <span>Gastos totales</span>
                            <strong id="gastosTotales">
                                S/ 0
                            </strong>
                        </div>

                        <div class="metric-card success">
                            <span>Dinero restante</span>
                            <strong id="saldoDisponible">
                                S/ 0
                            </strong>
                        </div>

                        <div class="metric-card gold">
                            <span>Nivel financiero</span>
                            <strong id="estadoFinanciero">
                                Saludable
                            </strong>
                        </div>

                    </div>

                    <!-- CHART -->
                    <div class="chart-card">

                        <div class="chart-header">
                            <h3>Distribución de gastos</h3>

                            <p>
                                Observa cómo se reparte tu dinero cada mes.
                            </p>
                        </div>

                        <canvas id="presupuestoChart"></canvas>

                    </div>

                    <!-- IMPACT -->
                    <div class="impact-card"
                         id="impactCard">

                        <div class="impact-left">

                            <div class="impact-icon">
                                💡
                            </div>

                            <div>
                                <p>Impacto estimado</p>

                                <h4 id="impactValue">
                                    +10 pts
                                </h4>
                            </div>

                        </div>

                        <span id="impactText">
                            Mantener capacidad de ahorro mejora tu perfil financiero.
                        </span>

                    </div>

                </div>

            </div>

        </main>

        <script>

            const ingreso = document.getElementById("ingreso");

            const vivienda = document.getElementById("vivienda");
            const comida = document.getElementById("comida");
            const transporte = document.getElementById("transporte");
            const ocio = document.getElementById("ocio");
            const ahorro = document.getElementById("ahorro");

            const gastosTotales = document.getElementById("gastosTotales");
            const saldoDisponible = document.getElementById("saldoDisponible");
            const estadoFinanciero = document.getElementById("estadoFinanciero");

            const impactValue = document.getElementById("impactValue");
            const impactText = document.getElementById("impactText");
            const impactCard = document.getElementById("impactCard");

            function money(n) {
                return new Intl.NumberFormat(
                        "es-PE",
                        {
                            style: "currency",
                            currency: "PEN",
                            maximumFractionDigits: 0
                        }
                ).format(n);
            }

            const ctx = document.getElementById("presupuestoChart");

            const presupuestoChart = new Chart(ctx, {

                type: "doughnut",

                data: {
                    labels: [],
                    datasets: [{
                            data: [],

                            backgroundColor: [
                                "#36D399",
                                "#60A5FA",
                                "#F59E0B",
                                "#F472B6",
                                "#A78BFA"
                            ],

                            borderColor: "#131C2B",
                            borderWidth: 4,

                            hoverOffset: 12
                        }]
                },

                options: {

                    responsive: true,

                    maintainAspectRatio: false,

                    cutout: "68%",

                    plugins: {

                        legend: {

                            position: "bottom",

                            labels: {

                                color: "#EAF0F6",

                                padding: 18,

                                font: {
                                    size: 13,
                                    family: "'DM Sans', sans-serif"
                                }
                            }
                        },

                        tooltip: {

                            backgroundColor: "#0F1623",

                            borderColor: "#1E2839",

                            borderWidth: 1,

                            titleColor: "#FFFFFF",

                            bodyColor: "#EAF0F6",

                            callbacks: {

                                label: function (context) {

                                    return context.label + ": "
                                            + money(context.parsed);
                                }
                            }
                        }
                    }
                }
            });

            function actualizar() {

                document.getElementById("viviendaValue").textContent =
                        money(vivienda.value);

                document.getElementById("comidaValue").textContent =
                        money(comida.value);

                document.getElementById("transporteValue").textContent =
                        money(transporte.value);

                document.getElementById("ocioValue").textContent =
                        money(ocio.value);

                document.getElementById("ahorroValue").textContent =
                        money(ahorro.value);

                const total =
                        Number(vivienda.value)
                        + Number(comida.value)
                        + Number(transporte.value)
                        + Number(ocio.value)
                        + Number(ahorro.value);

                const restante =
                        Number(ingreso.value) - total;

                gastosTotales.textContent = money(total);

                saldoDisponible.textContent =
                        money(restante);

                // ESTADO
                if (restante >= 1000) {

                    estadoFinanciero.textContent =
                            "Excelente";

                    impactValue.textContent =
                            "+15 pts";

                    impactText.textContent =
                            "Tus finanzas muestran una gran capacidad de ahorro.";

                    impactCard.classList.remove("negative");

                } else if (restante >= 0) {

                    estadoFinanciero.textContent =
                            "Saludable";

                    impactValue.textContent =
                            "+8 pts";

                    impactText.textContent =
                            "Mantienes un equilibrio financiero positivo.";

                    impactCard.classList.remove("negative");

                } else {

                    estadoFinanciero.textContent =
                            "Riesgoso";

                    impactValue.textContent =
                            "-12 pts";

                    impactText.textContent =
                            "Tus gastos superan tus ingresos.";

                    impactCard.classList.add("negative");
                }

                // CHART
                presupuestoChart.data.labels = [
                    "Vivienda",
                    "Comida",
                    "Transporte",
                    "Entretenimiento",
                    "Ahorro"
                ];

                presupuestoChart.data.datasets[0].data = [
                    vivienda.value,
                    comida.value,
                    transporte.value,
                    ocio.value,
                    ahorro.value
                ];

                presupuestoChart.update();
            }

            ingreso.addEventListener("input", actualizar);

            vivienda.addEventListener("input", actualizar);
            comida.addEventListener("input", actualizar);
            transporte.addEventListener("input", actualizar);
            ocio.addEventListener("input", actualizar);
            ahorro.addEventListener("input", actualizar);

            actualizar();

        </script>

    </body>
</html>