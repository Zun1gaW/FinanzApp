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
                   class="tab active">
                    Ahorros
                </a>

                <a href="${pageContext.request.contextPath}/simuladores/presupuesto"
                   class="tab">
                    Presupuesto
                </a>

            </div>

            <!-- GRID -->
            <div class="sim-grid ahorros-grid">

                <!-- PANEL IZQUIERDO -->
                <div class="sim-panel">

                    <div class="panel-title">
                        💰 Ahorro e inversión
                    </div>

                    <div class="field">
                        <label>Capital inicial</label>

                        <input type="number"
                               id="capitalInicial"
                               value="1000"
                               min="0">
                    </div>

                    <div class="field">
                        <label>
                            Aporte mensual:
                            <span id="aporteValue">S/ 500</span>
                        </label>

                        <input type="range"
                               id="aporteMensual"
                               min="50"
                               max="3000"
                               step="50"
                               value="500">
                    </div>

                    <div class="field">
                        <label>
                            Tasa anual:
                            <span id="tasaValue">8%</span>
                        </label>

                        <input type="range"
                               id="tasaAnual"
                               min="1"
                               max="20"
                               step="0.5"
                               value="8">
                    </div>

                    <div class="field">
                        <label>
                            Horizonte:
                            <span id="aniosValue">10 años</span>
                        </label>

                        <input type="range"
                               id="anios"
                               min="1"
                               max="40"
                               step="1"
                               value="10">
                    </div>

                    <div class="cuota-box">
                        <p>Saldo final estimado</p>
                        <h2 id="saldoFinal">S/ 0</h2>
                    </div>

                </div>

                <!-- PANEL DERECHO -->
                <div class="sim-content">

                    <!-- MÉTRICAS -->
                    <div class="metrics">

                        <div class="metric-card">
                            <span>Total aportado</span>
                            <strong id="totalAportado">S/ 0</strong>
                        </div>

                        <div class="metric-card success">
                            <span>Intereses ganados</span>
                            <strong id="interesesGanados">S/ 0</strong>
                        </div>

                        <div class="metric-card gold">
                            <span>Multiplicador</span>
                            <strong id="multiplicador">0x</strong>
                        </div>

                    </div>

                    <!-- CHART -->
                    <div class="chart-card">

                        <div class="chart-header">
                            <h3>Poder del interés compuesto</h3>

                            <p>
                                Observa cómo crece tu ahorro con el tiempo.
                            </p>
                        </div>

                        <canvas id="ahorroChart"></canvas>

                    </div>

                    <!-- IMPACTO -->
                    <div class="impact-card">

                        <div class="impact-left">

                            <div class="impact-icon">
                                📈
                            </div>

                            <div>
                                <p>Impacto estimado en FinScore</p>
                                <h4>+15 pts</h4>
                            </div>

                        </div>

                        <span>
                            Ahorrar consistentemente fortalece tu perfil financiero.
                        </span>

                    </div>

                </div>

            </div>

        </main>

        <script>

            const aporte = document.getElementById("aporteMensual");
            const tasa = document.getElementById("tasaAnual");
            const anios = document.getElementById("anios");

            const aporteValue = document.getElementById("aporteValue");
            const tasaValue = document.getElementById("tasaValue");
            const aniosValue = document.getElementById("aniosValue");

            const totalAportado = document.getElementById("totalAportado");
            const interesesGanados = document.getElementById("interesesGanados");
            const saldoFinal = document.getElementById("saldoFinal");
            const multiplicador = document.getElementById("multiplicador");

            const ctx = document
                    .getElementById("ahorroChart")
                    .getContext("2d");

            let chart;

            function formatMoney(value) {
                return new Intl.NumberFormat("es-PE", {
                    style: "currency",
                    currency: "PEN",
                    maximumFractionDigits: 0
                }).format(value);
            }

            function actualizarLabels() {

                aporteValue.innerText = formatMoney(aporte.value);

                tasaValue.innerText = tasa.value + "%";

                aniosValue.innerText = anios.value + " años";
            }

            async function calcular() {

                actualizarLabels();

                const params = new URLSearchParams();

                params.append(
                        "capitalInicial",
                        document.getElementById("capitalInicial").value
                        );

                params.append("aporteMensual", aporte.value);
                params.append("tasaAnual", tasa.value);
                params.append("anios", anios.value);

                const response = await fetch(
                        "${pageContext.request.contextPath}/simuladores/ahorros",
                        {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-www-form-urlencoded"
                            },
                            body: params.toString()
                        }
                );

                const data = await response.json();

                if (!data.ok) {
                    alert(data.mensaje);
                    return;
                }

                totalAportado.innerText =
                        formatMoney(data.totalAportado);

                interesesGanados.innerText =
                        formatMoney(data.interesesGanados);

                saldoFinal.innerText =
                        formatMoney(data.saldoFinal);

                multiplicador.innerText =
                        data.multiplicador.toFixed(2) + "x";
                console.log(data);
                renderChart(data);
            }

            function renderChart(data) {

                if (chart) {
                    chart.destroy();
                }

                chart = new Chart(ctx, {

                    type: "line",

                    data: {
                        labels: data.labels,

                        datasets: [

                            {
                                label: "Saldo total",

                                data: data.saldoData,

                                borderColor: "#36D399",

                                backgroundColor: "rgba(54,211,153,.15)",

                                fill: true,

                                tension: 0.35,

                                borderWidth: 3
                            },

                            {
                                label: "Total aportado",

                                data: data.aportadoData,

                                borderColor: "#7A8BA3",

                                borderDash: [6, 6],

                                tension: 0.35,

                                borderWidth: 2
                            }
                        ]
                    },

                    options: {

                        responsive: true,

                        maintainAspectRatio: false,

                        interaction: {
                            mode: "index",
                            intersect: false
                        },

                        plugins: {

                            legend: {
                                labels: {
                                    color: "#EAF0F6"
                                }
                            },

                            tooltip: {

                                enabled: true,

                                backgroundColor: "#131C2B",

                                borderColor: "#1E2839",

                                borderWidth: 1,

                                titleColor: "#EAF0F6",

                                bodyColor: "#EAF0F6",

                                padding: 12,

                                callbacks: {

                                    label: function (context) {

                                        return context.dataset.label + ": " +
                                                formatMoney(context.raw);
                                    }
                                }
                            }
                        },

                        scales: {

                            x: {

                                ticks: {
                                    color: "#7A8BA3"
                                },

                                grid: {
                                    color: "#1E2839"
                                }
                            },

                            y: {

                                ticks: {

                                    color: "#7A8BA3",

                                    callback: function (value) {
                                        return "S/ " + value.toLocaleString("es-PE");
                                    }
                                },

                                grid: {
                                    color: "#1E2839"
                                }
                            }
                        }
                    }
                });
            }

            // AUTO UPDATE
            aporte.addEventListener("input", calcular);
            tasa.addEventListener("input", calcular);
            anios.addEventListener("input", calcular);

            document.getElementById("capitalInicial")
                    .addEventListener("input", calcular);

            // Primera carga
            calcular();

        </script>
    </body>
</html>