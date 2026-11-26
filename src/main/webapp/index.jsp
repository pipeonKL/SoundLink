<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SoundLink | Música en vivo en Colombia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
</head>
<body>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<main>
    <section class="hero">
        <div class="container hero-grid">
            <div>
                <span class="hero-badge">🎵 La escena musical de Colombia en un solo lugar</span>
                <h1>Conectamos la <span>música en vivo</span> en Colombia</h1>
                <p class="hero-subtitle">
                    La plataforma que une artistas, venues y productores para crear experiencias musicales inolvidables.
                </p>
                <div class="hero-cta">
                    <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary btn-lg">Comenzar gratis</a>
                    <a href="${pageContext.request.contextPath}/venues.jsp" class="btn btn-outline btn-lg">Explorar venues</a>
                </div>
                <div class="hero-stats">
                    <div class="stat-item">
                        <strong>+120</strong>
                        <span>Artistas verificados</span>
                    </div>
                    <div class="stat-item">
                        <strong>+45</strong>
                        <span>Venues activos</span>
                    </div>
                    <div class="stat-item">
                        <strong>6 ciudades</strong>
                        <span>Cobertura nacional</span>
                    </div>
                </div>
            </div>

            <div class="hero-visual">
                <div class="hero-card-stack">
                    <img src="https://images.unsplash.com/photo-1501386761578-eac5c94b800a?auto=format&fit=crop&w=900&q=80" alt="Concierto en vivo Colombia">
                    <div class="hero-card-caption">
                        <div>
                            <strong>Noche de Showcase en Vivo</strong>
                            <div style="font-size:0.84rem; color:var(--text-secondary);">Bogotá • Medellín • Barranquilla</div>
                        </div>
                        <span class="tag tag-accent">Booking Directo</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section" id="quien-eres">
        <div class="container">
            <div class="section-header centered">
                <div>
                    <h2 class="section-title">¿Quién eres?</h2>
                    <p class="section-subtitle">SoundLink está diseñado para todos los actores de la música en vivo</p>
                </div>
            </div>

            <div class="roles-grid">
                <div class="role-card">
                    <div class="role-icon">🎸</div>
                    <h3>Artistas y Músicos</h3>
                    <p>Solistas y agrupaciones independientes que buscan escenarios y contrataciones transparentes.</p>
                    <ul class="role-perks">
                        <li>Portafolio profesional y rider técnico</li>
                        <li>Tarifas base y recepción de ofertas</li>
                        <li>Código QR compartible para tu perfil</li>
                    </ul>
                </div>

                <div class="role-card">
                    <div class="role-icon">🏟️</div>
                    <h3>Venues y Escenarios</h3>
                    <p>Bares, clubes y foros culturales que buscan talento musical adaptado a su formato y público.</p>
                    <ul class="role-perks">
                        <li>Filtros por género, ciudad y presupuesto</li>
                        <li>Consulta de disponibilidad en calendario</li>
                        <li>Reseñas verificadas de otros escenarios</li>
                    </ul>
                </div>

                <div class="role-card">
                    <div class="role-icon">🎛️</div>
                    <h3>Productores y Mánagers</h3>
                    <p>Representantes y organizadores que gestionan fechas, cotizaciones y múltiples agrupaciones.</p>
                    <ul class="role-perks">
                        <li>Gestión centralizada de calendario e integrantes</li>
                        <li>Negociación ágil de contraofertas</li>
                        <li>Notificaciones inmediatas de estado</li>
                    </ul>
                </div>
            </div>
        </div>
    </section>

    <section class="section" style="background: var(--bg-surface); border-top: 1px solid var(--border-color); border-bottom: 1px solid var(--border-color);">
        <div class="container">
            <div class="section-header">
                <div>
                    <h2 class="section-title">🔥 Venues Destacados</h2>
                    <p class="section-subtitle">Escenarios con las puertas abiertas a música en vivo</p>
                </div>
                <a href="${pageContext.request.contextPath}/venues.jsp" class="btn btn-outline">Ver todos los venues →</a>
            </div>

            <div class="cards-grid-4">
                <c:forEach var="v" items="${applicationScope.venuesList}" begin="0" end="3">
                    <article class="media-card" onclick="window.location.href='${pageContext.request.contextPath}/venues.jsp'">
                        <div class="card-cover">
                            <img src="${v.fotoUrl}" alt="${v.nombre}">
                            <span class="badge-float">${v.tipo eq 'Bar' ? '🍺 Bar' : '🎉 Club'}</span>
                        </div>
                        <div class="card-body">
                            <h3 class="card-title">${v.nombre}</h3>
                            <div class="card-meta">${v.ubicacion} • ${v.aforo} personas</div>
                            <div class="tags-row">
                                <c:forEach var="g" items="${v.generos}" begin="0" end="2">
                                    <span class="tag">${g}</span>
                                </c:forEach>
                                <c:if test="${v.generos.size() > 3}">
                                    <span class="tag tag-accent">+${v.generos.size() - 3}</span>
                                </c:if>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="section-header">
                <div>
                    <h2 class="section-title">⭐ Talento Destacado</h2>
                    <p class="section-subtitle">Músicos y agrupaciones listas para tu próximo show</p>
                </div>
                <a href="${pageContext.request.contextPath}/artistas.jsp" class="btn btn-outline">Explorar artistas →</a>
            </div>

            <div class="cards-grid-4">
                <c:forEach var="m" items="${applicationScope.musicosList}" begin="0" end="3">
                    <article class="media-card" onclick="window.location.href='${pageContext.request.contextPath}/artistas.jsp'">
                        <div class="card-cover">
                            <img src="${m.fotoUrl}" alt="${m.nombreArtistico}">
                            <span class="badge-float">${m.tipo}</span>
                            <span class="badge-status ${m.disponible ? 'badge-available' : 'badge-limited'}">
                                ${m.disponible ? 'Disponible' : 'Agenda limitada'}
                            </span>
                        </div>
                        <div class="card-body">
                            <h3 class="card-title">${m.nombreArtistico}</h3>
                            <div class="card-meta">${m.ciudad} • ${m.rating} ⭐ (${m.totalResenas})</div>
                            <div class="tags-row">
                                <span class="tag tag-accent">${m.precioFormateado}</span>
                                <span class="tag">${m.genero}</span>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="section" style="padding-top: 12px;">
        <div class="container">
            <div class="cta-banner">
                <h2>¿Listo para empezar?</h2>
                <p>Únete a la comunidad de música en vivo más grande de Colombia. Es gratis y solo toma un minuto.</p>
                <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary btn-lg">Crear cuenta gratis</a>
            </div>
        </div>
    </section>
</main>

<jsp:include page="/WEB-INF/includes/footer.jsp" />

</body>
</html>
