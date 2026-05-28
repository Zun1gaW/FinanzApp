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
                   class="tab active">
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
                        🧮 Tus deudas
                    </div>

                    <!-- DEUDAS -->
                    <div class="debt-list">

                        <div class="debt-card">
                            <div class="debt-top">
                                <span>Tarjeta Visa</span>
                                <strong>32%</strong>
                            </div>

                            <h3>S/ 4,500</h3>
                        </div>

                        <div class="debt-card">
                            <div class="debt-top">
                                <span>Tarjeta Mastercard</span>
                                <strong>28%</strong>
                            </div>

                            <h3>S/ 2,800</h3>
                        </div>

                        <div class="debt-card">
                            <div class="debt-top">
                                <span>Préstamo personal</span>
                                <strong>18%</strong>
                            </div>

                            <h3>S/ 8,000</h3>
                        </div>

                    </div>

                    <!-- PAGO -->
                    <div class="field">

                        <label>
                            Pago mensual:
                            <span id="pagoMensualLabel">
                                S/ 1,200
                            </span>
                        </label>

                        <input type="range"
                               id="pagoRange"
                               min="300"
                               max="3000"
                               step="50"
                               value="1200">

                    </div>

                </div>

                <!-- CONTENT -->
                <div class="sim-content">

                    <!-- RESULTADOS -->
                    <div class="compare-grid">

                        <!-- SNOWBALL -->
                        <div class="compare-card">

                            <p>❄️ Bola de nieve</p>

                            <h2 id="snowMeses">
                                0 meses
                            </h2>

                            <span id="snowIntereses">
                                S/ 0 intereses
                            </span>

                        </div>

                        <!-- AVALANCHE -->
                        <div class="compare-card active">

                            <p>🏔️ Avalancha</p>

                            <h2 id="avaMeses">
                                0 meses
                            </h2>

                            <span id="avaIntereses">
                                S/ 0 intereses
                            </span>

                        </div>

                    </div>

                    <!-- CHART -->
                    <div class="chart-card">

                        <div class="chart-header">
                            <h3>Comparativa</h3>
                            <p>
                                Compara el tiempo e intereses entre estrategias
                            </p>
                        </div>

                        <canvas id="debtChart"></canvas>

                    </div>

                    <!-- IMPACT -->
                    <div class="impact-card">

                        <div class="impact-left">

                            <div class="impact-icon">
                                📈
                            </div>

                            <div>
                                <p>Impacto estimado en FinScore</p>
                                <h4>+20 pts</h4>
                            </div>

                        </div>

                        <span>
                            Pagar deudas consistentemente mejora tu salud financiera
                        </span>

                    </div>

                </div>

            </section>
        </main>

        <script>

            const pagoRange = document.getElementById("pagoRange");
            const pagoMensualLabel =
                    document.getElementById("pagoMensualLabel");

            const snowMeses = document.getElementById("snowMeses");
            const snowIntereses =
                    document.getElementById("snowIntereses");

            const avaMeses = document.getElementById("avaMeses");
            const avaIntereses =
                    document.getElementById("avaIntereses");

            // FORMAT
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

            // DEUDAS
            const deudasBase = [
                {
                    nombre: "Tarjeta Visa",
                    saldo: 4500,
                    tasa: 32
                },
                {
                    nombre: "Tarjeta Mastercard",
                    saldo: 2800,
                    tasa: 28
                },
                {
                    nombre: "Préstamo personal",
                    saldo: 8000,
                    tasa: 18
                }
            ];

            // SIMULATION
            function simular(estrategia, pagoMensual) {

                const list =
                        [...deudasBase]
                        .map(d => ({...d}))
                        .sort((a, b) => {

                            if (estrategia === "snowball") {
                                return a.saldo - b.saldo;
                            }

                            return b.tasa - a.tasa;
                        });

                let meses = 0;
                let intereses = 0;

                while (
                        list.some(d => d.saldo > 0)
                        &&
                        meses < 600
                        ) {

                    meses++;

                    let restante = pagoMensual;

                    // INTERESES
                    list.forEach(d => {

                        if (d.saldo <= 0)
                            return;

                        const interes =
                                (d.saldo * d.tasa)
                                /
             100
                                /
             12;

                        d.saldo += interes;

                        intereses += interes;
                    });

                    // PAGOS
                    for (const d of list) {

                        if (d.saldo <= 0 || restante <= 0)
                            continue;
                        const min = Math.min(d.saldo, 50);

                        const pago =
                                Math.min(
                                        d.saldo,
                                        Math.max(min, restante)
                                        );

                        d.saldo -= pago;

                        restante -= pago;
                    }
                }

                return {
                    meses,
                    intereses: Math.round(intereses)
                };
            }

            // CHART
            const ctx =
                    document.getElementById("debtChart");

            const debtChart = new Chart(ctx, {

                type: "bar",

                data: {
                    labels: [
                        "Bola de nieve",
                        "Avalancha"
                    ],

                    datasets: [
                        {
                            label: "Meses",
                            data: [],
                            backgroundColor: "#36D399",
                            borderRadius: 8
                        },
                        {
                            label: "Intereses",
                            data: [],
                            backgroundColor: "#DC2626",
                            borderRadius: 8
                        }
                    ]
                },

                options: {

                    responsive: true,
                    maintainAspectRatio: false,

                    plugins: {
                        legend: {
                            labels: {
                                color: "#EAF0F6"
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
                                color: "#7A8BA3"
                            },
                            grid: {
                                color: "rgba(255,255,255,.04)"
                            }
                        }
                    }
                }
            });

            // UPDATE
            function calcular() {

                const pago =
                        Number(pagoRange.value);

                pagoMensualLabel.textContent =
                        money(pago);

                const snow =
                        simular("snowball", pago);

                const ava =
                        simular("avalanche", pago);

                // UI
                snowMeses.textContent =
                        snow.meses + " meses";

                snowIntereses.textContent =
                        money(snow.intereses)
                        + " intereses";

                avaMeses.textContent =
                        ava.meses + " meses";

                avaIntereses.textContent =
                        money(ava.intereses)
                        + " intereses";

                // CHART
                debtChart.data.datasets[0].data = [
                    snow.meses,
                    ava.meses
                ];

                debtChart.data.datasets[1].data = [
                    snow.intereses,
                    ava.intereses
                ];

                debtChart.update();
            }

            pagoRange.addEventListener(
                    "input",
                    calcular
                    );

            calcular();

        </script>

    </body>
</html>