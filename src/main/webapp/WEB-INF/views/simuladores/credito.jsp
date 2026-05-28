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
                   class="tab active">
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
                   class="tab">
                    Presupuesto
                </a>

            </div>

            <!-- GRID -->
            <section class="sim-grid">

                <!-- PANEL -->
                <div class="sim-panel">

                    <div class="panel-title">
                        Parámetros
                    </div>

                    <!-- MONTO -->
                    <div class="field">
                        <label>Monto del préstamo</label>

                        <input type="number"
                               id="montoInput"
                               value="15000">

                        <input type="range"
                               id="montoRange"
                               min="1000"
                               max="100000"
                               step="500"
                               value="15000">
                    </div>

                    <!-- PLAZO -->
                    <div class="field">
                        <label>
                            Plazo:
                            <span id="plazoValue">24</span>
                            meses
                        </label>

                        <input type="range"
                               id="plazoRange"
                               min="6"
                               max="84"
                               step="1"
                               value="24">
                    </div>

                    <!-- TASA -->
                    <div class="field">
                        <label>
                            Tasa anual:
                            <span id="tasaValue">18</span>%
                        </label>

                        <input type="range"
                               id="tasaRange"
                               min="1"
                               max="60"
                               step="0.5"
                               value="18">
                    </div>

                    <!-- CUOTA -->
                    <div class="cuota-box">
                        <p>Cuota mensual</p>

                        <h2 id="cuotaMensual">
                            S/ 0
                        </h2>
                    </div>

                </div>

                <!-- CONTENT -->
                <div class="sim-content">

                    <!-- METRICS -->
                    <div class="metrics">

                        <div class="metric-card">
                            <span>Total a pagar</span>
                            <strong id="totalPago">S/ 0</strong>
                        </div>

                        <div class="metric-card">
                            <span>Total intereses</span>
                            <strong class="danger"
                                    id="totalInteres">
                                S/ 0
                            </strong>
                        </div>

                        <div class="metric-card">
                            <span>Costo extra</span>
                            <strong class="gold"
                                    id="costoExtra">
                                0%
                            </strong>
                        </div>

                    </div>

                    <!-- CHART -->
                    <div class="chart-card">

                        <div class="chart-header">
                            <h3>Evolución del saldo</h3>
                            <p>Visualiza cómo disminuye tu deuda</p>
                        </div>

                        <canvas id="saldoChart"></canvas>

                    </div>

                    <!-- IMPACT -->
                    <div class="impact-card"
                         id="impactCard">

                        <div class="impact-left">

                            <div class="impact-icon">
                                📈
                            </div>

                            <div>
                                <p>Impacto estimado en FinScore</p>

                                <h4 id="impactValue">
                                    +12 pts
                                </h4>
                            </div>

                        </div>

                        <span id="impactText">
                            Una tasa saludable mejora tu perfil financiero
                        </span>

                    </div>

                </div>

            </section>

        </main>

        <script>

            const montoInput = document.getElementById("montoInput");
            const montoRange = document.getElementById("montoRange");

            const plazoRange = document.getElementById("plazoRange");
            const tasaRange = document.getElementById("tasaRange");

            const plazoValue = document.getElementById("plazoValue");
            const tasaValue = document.getElementById("tasaValue");

            const cuotaMensual = document.getElementById("cuotaMensual");
            const totalPago = document.getElementById("totalPago");
            const totalInteres = document.getElementById("totalInteres");
            const costoExtra = document.getElementById("costoExtra");

            const impactValue = document.getElementById("impactValue");
            const impactText = document.getElementById("impactText");
            const impactCard = document.getElementById("impactCard");

            // FORMAT MONEY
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

            // CHART
            const ctx = document.getElementById("saldoChart");

            const saldoChart = new Chart(ctx, {
                type: "line",
                data: {
                    labels: [],
                    datasets: [{
                            label: "Saldo restante",
                            data: [],
                            borderColor: "#36D399",
                            backgroundColor: "rgba(54,211,153,.12)",
                            fill: true,
                            tension: .35,
                            borderWidth: 3,
                            pointRadius: 0,
                            pointHoverRadius: 6,
                            pointHoverBackgroundColor: "#36D399",
                            pointHoverBorderColor: "#fff",
                            pointHoverBorderWidth: 2
                        }]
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
            display: false
        },

        tooltip: {

            enabled: true,

            backgroundColor: "#131C2B",

            borderColor: "#1E2839",

            borderWidth: 1,

            titleColor: "#EAF0F6",

            bodyColor: "#EAF0F6",

            padding: 12,

            displayColors: false,

            callbacks: {

                label: function(context) {

                    return "Saldo: " +
                            money(context.raw);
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
                color: "rgba(255,255,255,.04)"
            }
        },

        y: {

            ticks: {

                color: "#7A8BA3",

                callback: function(value) {
                    return "S/ " +
                            Number(value)
                                    .toLocaleString("es-PE");
                }
            },

            grid: {
                color: "rgba(255,255,255,.04)"
            }
        }
    }
}
            });

            // CALCULATE
            function calcular() {

                const monto = Number(montoInput.value);
                const plazo = Number(plazoRange.value);
                const tasa = Number(tasaRange.value);

                plazoValue.textContent = plazo;
                tasaValue.textContent = tasa;

                montoRange.value = monto;

                const r = tasa / 100 / 12;

                const cuota =
                        (monto * r)
                        /
                        (1 - Math.pow(1 + r, -plazo));

                let saldo = monto;
                let intereses = 0;

                const labels = [];
                const saldos = [];

                for (let i = 1; i <= plazo; i++) {

                    const interes = saldo * r;
                    const capital = cuota - interes;

                    saldo -= capital;

                    intereses += interes;

                    labels.push("Mes " + i);
                    saldos.push(Math.max(0, saldo.toFixed(0)));
                }

                const total = cuota * plazo;

                cuotaMensual.textContent = money(cuota);
                totalPago.textContent = money(total);
                totalInteres.textContent = money(intereses);

                const extra =
                        ((intereses / monto) * 100).toFixed(1);

                costoExtra.textContent = extra + "%";

                // UPDATE CHART
                saldoChart.data.labels = labels;
                saldoChart.data.datasets[0].data = saldos;
                saldoChart.update();

                // SCORE IMPACT
                if (tasa < 20) {

                    impactValue.textContent = "+12 pts";
                    impactText.textContent =
                            "Una tasa saludable mejora tu perfil financiero";

                    impactCard.classList.remove("negative");

                } else {

                    impactValue.textContent = "-8 pts";
                    impactText.textContent =
                            "Tasas altas pueden afectar tu salud financiera";

                    impactCard.classList.add("negative");
                }
            }

            // EVENTS
            montoInput.addEventListener("input", calcular);
            montoRange.addEventListener("input", e => {
                montoInput.value = e.target.value;
                calcular();
            });

            plazoRange.addEventListener("input", calcular);
            tasaRange.addEventListener("input", calcular);

            calcular();

        </script>

    </body>
</html>