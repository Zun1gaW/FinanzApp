<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Blog financiero — FinanzApp</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Syne:wght@700;800&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Space+Grotesk:wght@300..700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/listado.css"/>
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
                <div class="nav-links">
                    <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/simuladores/credito">Simuladores</a>
                    <a href="${pageContext.request.contextPath}/blog" class="active">Blog</a>
                </div>
                <div class="nav-actions">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuarioId}">
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn-ghost">Dashboard</a>
                            <a href="${pageContext.request.contextPath}/logout"    class="btn-ghost">Salir</a>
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

            <!-- Hero + búsqueda + categorías -->
            <div class="hero">
                <h1>Blog <span class="grad-text">financiero</span></h1>
                <p>Artículos prácticos para mejorar tus finanzas. Cada lectura suma puntos a tu FinScore.</p>

                <div class="search-wrap">
                    <svg class="search-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                    </svg>
                    <form method="get" action="${pageContext.request.contextPath}/blog">
                        <input class="search-input" type="text" name="q" placeholder="Buscar artículos…"
                               value="${not empty busqueda ? busqueda : ''}">
                        <button class="search-btn" type="submit">Buscar</button>
                    </form>
                </div>

                <div class="cats">
                    <a href="${pageContext.request.contextPath}/blog"
                       class="cat-btn ${empty categoriaActiva ? 'active' : ''}">Todos</a>
                    <c:forEach var="cat" items="${categorias}">
                        <a href="${pageContext.request.contextPath}/blog?cat=${cat.slug}"
                           class="cat-btn ${cat.slug eq categoriaActiva ? 'active' : ''}">
                            <c:if test="${not empty cat.icono}">${cat.icono}</c:if>
                            ${cat.nombre}
                        </a>
                    </c:forEach>
                </div>
            </div>

            <!-- Banner para usuarios no logueados -->
            <c:if test="${empty sessionScope.usuarioId}">
                <div class="login-banner">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <line x1="12" y1="8" x2="12" y2="12"/>
                    <line x1="12" y1="16" x2="12.01" y2="16"/>
                    </svg>
                    <span>
                        <a href="${pageContext.request.contextPath}/registro">Crea tu cuenta gratis</a>
                        para guardar tu progreso y ganar puntos por cada artículo que leas.
                    </span>
                </div>
            </c:if>

            <!-- Info de búsqueda activa -->
            <c:if test="${not empty busqueda}">
                <div class="result-info">
                    Resultados para: <strong style="color:var(--fg)">"${busqueda}"</strong>
                    <a href="${pageContext.request.contextPath}/blog">✕ Limpiar</a>
                </div>
            </c:if>

            <!-- Grid -->
            <c:choose>
                <c:when test="${empty articulos}">
                    <div class="empty">
                        <div class="empty-emoji">📭</div>
                        <h3>No hay artículos aquí todavía</h3>
                        <p>Prueba con otra categoría o búsqueda diferente.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="grid">
                        <c:forEach var="art" items="${articulos}">
                            <a href="${pageContext.request.contextPath}/blog/articulo/${art.slug}"
                               class="article-card">
                                <c:choose>
                                    <c:when test="${not empty art.imagenUrl}">
                                        <img src="${art.imagenUrl}" alt="${art.titulo}" class="card-thumb" loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="card-placeholder">${art.categoriaIcono}</div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="card-body">
                                    <div class="card-meta">
                                        <span class="cat-pill"
                                              style="background:${art.categoriaColor}22;
                                              color:${art.categoriaColor};
                                              border:1px solid ${art.categoriaColor}44">
                                            ${art.categoriaNombre}
                                        </span>
                                        <span class="nivel-pill">${art.nivelLabel}</span>
                                        <c:if test="${art.leido}">
                                            <span class="read-pill">✓ Leído</span>
                                        </c:if>
                                    </div>

                                    <div class="card-title">${art.titulo}</div>
                                    <div class="card-resumen">${art.resumen}</div>

                                    <div class="card-footer">
                                        <span>
                                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:middle;margin-right:3px">
                                            <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
                                            </svg>
                                            ${art.tiempoLecturaMin} min
                                        </span>
                                        <span>${art.fechaFormateada}</span>
                                        <span class="pts-badge">+${art.puntosLectura} pts</span>
                                    </div>
                                </div>
                            </a>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- Paginador -->
            <c:if test="${totalPaginas > 1}">
                <div class="paginator">
                    <c:set var="catParam" value="${not empty categoriaActiva ? '&cat='.concat(categoriaActiva) : ''}"/>
                    <a href="${pageContext.request.contextPath}/blog?p=${paginaActual - 1}${catParam}"
                       class="pag-btn ${paginaActual <= 1 ? 'disabled' : ''}">‹</a>
                    <c:forEach begin="1" end="${totalPaginas}" var="p">
                        <a href="${pageContext.request.contextPath}/blog?p=${p}${catParam}"
                           class="pag-btn ${p eq paginaActual ? 'active' : ''}">${p}</a>
                    </c:forEach>
                    <a href="${pageContext.request.contextPath}/blog?p=${paginaActual + 1}${catParam}"
                       class="pag-btn ${paginaActual >= totalPaginas ? 'disabled' : ''}">›</a>
                </div>
            </c:if>

        </div>
    </body>
</html>
