<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${articulo.titulo} — FinanzApp Blog</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Syne:wght@700;800&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Space+Grotesk:wght@300..700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle.css"/>
    </head>
    <body>

        <!-- NAVBAR -->
        <nav class="navbar">
            <div class="nav-inner">
                <a href="${pageContext.request.contextPath}/" class="nav-logo">
                    <div class="nav-logo-icon">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/><polyline points="16 7 22 7 22 13"/>
                        </svg>
                    </div>
                    <span class="nav-logo-text">FinanzApp</span>
                </a>

                <a href="${pageContext.request.contextPath}/blog" class="nav-back">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/>
                    </svg>
                    Volver al blog
                </a>

                <div class="nav-actions">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuarioId}">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn-ghost">Dashboard</a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/login"    class="btn-ghost">Ingresar</a>
                            <a href="${pageContext.request.contextPath}/registro"  class="btn-cta">Registrarse</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </nav>

        <div class="page">

            <!-- CONTENIDO PRINCIPAL -->
            <article>
                <div class="article-header">
                    <div class="article-meta">
                        <span class="cat-pill"
                              style="background:${articulo.categoria.color}22;
                              color:${articulo.categoria.color};
                              border:1px solid ${articulo.categoria.color}44">
                            <c:if test="${not empty articulo.categoria.icono}">${articulo.categoria.icono} </c:if>
                            ${articulo.categoria.nombre}
                        </span>
                        <span class="nivel-pill">${articulo.nivelLabel}</span>
                        <c:if test="${yaLeido}"><span class="read-pill">✓ Ya lo leíste</span></c:if>
                        </div>

                        <h1 class="article-title">${articulo.titulo}</h1>
                    <p class="article-resumen">${articulo.resumen}</p>

                    <div class="article-info">
                        <div class="info-item">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                            </svg>
                            ${articulo.autor.nombreMostrar}
                        </div>
                        <div class="info-item">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
                            </svg>
                            ${articulo.tiempoLecturaMin} min de lectura
                        </div>
                        <div class="info-item">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/>
                            </svg>
                            ${articulo.fechaPublicacion}
                        </div>
                        <div class="info-item">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                            ${articulo.visitas} visitas
                        </div>
                        <div class="pts-info">
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                            <polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/>
                            </svg>
                            +${articulo.puntosLectura} pts al FinScore
                        </div>
                    </div>
                </div>

                <!-- Imagen -->
                <c:choose>
                    <c:when test="${not empty articulo.imagenUrl}">
                        <img src="${articulo.imagenUrl}" alt="${articulo.titulo}" class="article-img">
                    </c:when>
                    <c:otherwise>
                        <div class="article-img-placeholder">${articulo.categoria.icono}</div>
                    </c:otherwise>
                </c:choose>

                <!-- Contenido del artículo (HTML almacenado en BD) -->
                <div class="article-content">
                    ${articulo.contenido}
                </div>

                <!-- Caja de puntos al final -->
                <div class="pts-box">
                    <div class="pts-box-icon">⭐</div>
                    <div class="pts-box-text">
                        <h4>¿Terminaste de leer?</h4>
                        <p>Marca este artículo como leído y gana puntos para tu FinScore.</p>
                        <c:choose>
                            <c:when test="${not empty sessionScope.usuarioId}">
                                <c:choose>
                                    <c:when test="${yaLeido}">
                                        <button class="btn-read done" disabled>
                                            ✓ Ya ganaste estos puntos
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn-read" id="btnLeer"
                                                onclick="marcarLeido(${articulo.id})">
                                            Marcar como leído y ganar puntos
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <a href="${pageContext.request.contextPath}/registro" class="btn-read">
                                    Regístrate para ganar puntos
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="pts-box-num">+${articulo.puntosLectura}</div>
                </div>
            </article>

            <!-- SIDEBAR -->
            <aside class="sidebar">

                <!-- Score promo (solo si no está logueado) -->
                <c:if test="${empty sessionScope.usuarioId}">
                    <div class="score-panel">
                        <h4>Aprende y mejora tu FinScore</h4>
                        <p>Crea tu cuenta gratis para ganar puntos por cada artículo que leas y seguir tu progreso.</p>
                        <a href="${pageContext.request.contextPath}/registro">Crear cuenta gratis →</a>
                    </div>
                </c:if>

                <!-- Categorías -->
                <div class="panel">
                    <div class="panel-title">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/>
                        <line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/>
                        </svg>
                        Categorías
                    </div>
                    <div class="cat-list">
                        <a href="${pageContext.request.contextPath}/blog" class="cat-link">Todos los artículos</a>
                        <c:forEach var="cat" items="${categorias}">
                            <a href="${pageContext.request.contextPath}/blog?cat=${cat.slug}"
                               class="cat-link ${cat.id eq articulo.categoria.id ? 'active' : ''}">
                                <c:if test="${not empty cat.icono}">${cat.icono}</c:if>
                                ${cat.nombre}
                            </a>
                        </c:forEach>
                    </div>
                </div>

                <!-- Artículos relacionados -->
                <c:if test="${not empty relacionados}">
                    <div class="panel">
                        <div class="panel-title">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <polyline points="14 2 14 8 20 8"/>
                            </svg>
                            Artículos relacionados
                        </div>
                        <c:forEach var="rel" items="${relacionados}">
                            <a href="${pageContext.request.contextPath}/blog/articulo/${rel.slug}"
                               class="related-item">
                                <c:choose>
                                    <c:when test="${not empty rel.imagenUrl}">
                                        <img src="${rel.imagenUrl}" alt="${rel.titulo}" class="related-thumb">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="related-placeholder">${rel.categoriaIcono}</div>
                                    </c:otherwise>
                                </c:choose>
                                <div>
                                    <div class="related-title">${rel.titulo}</div>
                                    <div class="related-meta">${rel.tiempoLecturaMin} min · +${rel.puntosLectura} pts</div>
                                </div>
                            </a>
                        </c:forEach>
                    </div>
                </c:if>

            </aside>
        </div>

        <script>
            async function marcarLeido(articuloId) {
                const btn = document.getElementById('btnLeer');
                btn.disabled = true;
                btn.textContent = 'Guardando…';
                try {
                    const res = await fetch('${pageContext.request.contextPath}/blog/leer', {
                        method: 'POST',
                        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                        body: 'articuloId=' + articuloId
                    });
                    const data = await res.json();
                    if (data.ok) {
                        btn.className = 'btn-read done';
                        btn.textContent = '✓ +' + data.puntos + ' pts ganados';
                    } else {
                        btn.disabled = false;
                        btn.textContent = 'Marcar como leído y ganar puntos';
                    }
                } catch (e) {
                    btn.disabled = false;
                    btn.textContent = 'Marcar como leído y ganar puntos';
                }
            }
        </script>
    </body>
</html>
