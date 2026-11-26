<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Artistas | SoundLink</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
</head>
<body>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<section class="page-header">
    <div class="container">
        <h1 class="section-title">Artistas</h1>
        <p class="section-subtitle">Encuentra talento listo para tu venue, festival o evento privado</p>
    </div>
</section>

<main class="container catalog-layout">
    <aside class="filters-panel" id="artistsFilters">
        <div class="filters-header">
            <strong>Filtros</strong>
            <button type="button" class="btn btn-ghost btn-sm" onclick="resetArtistFilters()">Limpiar</button>
        </div>

        <div class="filter-group">
            <label class="filter-title">Disponibilidad</label>
            <label class="filter-check">
                <input type="checkbox" id="artAvailable"> Solo disponibles ahora
            </label>
        </div>

        <div class="filter-group">
            <label class="filter-title">Rango de presupuesto</label>
            <select id="artBudget" class="form-control">
                <option value="">Todos los rangos</option>
                <option value="budget">Budget (hasta $800k)</option>
                <option value="estandar">Estándar ($800k - $2M)</option>
                <option value="premium">Premium ($2M - $5M)</option>
                <option value="headline">Headline ($5M+)</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Formato</label>
            <select id="artFormat" class="form-control">
                <option value="">Todos los formatos</option>
                <option value="Solista">Solista</option>
                <option value="Dúo">Dúo</option>
                <option value="Banda completa">Banda completa</option>
                <option value="DJ">DJ / Set electrónico</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Géneros</label>
            <select id="artGenre" class="form-control">
                <option value="">Todos los géneros</option>
                <option value="Salsa">Salsa</option>
                <option value="Rock">Rock</option>
                <option value="Vallenato">Vallenato</option>
                <option value="Pop">Pop</option>
                <option value="Folclor">Folclor</option>
                <option value="Electrónica">Electrónica</option>
                <option value="Jazz">Jazz</option>
                <option value="Cumbia">Cumbia</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Ciudad</label>
            <select id="artCity" class="form-control">
                <option value="">Todas las ciudades</option>
                <option value="Barranquilla">Barranquilla</option>
                <option value="Bogotá">Bogotá</option>
                <option value="Medellín">Medellín</option>
                <option value="Cali">Cali</option>
                <option value="Cartagena">Cartagena</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Tipo de evento</label>
            <select id="artEvent" class="form-control">
                <option value="">Cualquier evento</option>
                <option value="Bar / Club">Bar / Club</option>
                <option value="Festival">Festival</option>
                <option value="Evento Privado">Evento Privado</option>
                <option value="Corporativo">Corporativo</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Modelo de contratación</label>
            <select id="artModel" class="form-control">
                <option value="">Todos los modelos</option>
                <option value="Garantia Fija">Garantía Fija</option>
                <option value="Porcentaje de Taquilla">Porcentaje de Taquilla</option>
                <option value="Evento Patrocinado">Evento Patrocinado</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Rating mínimo</label>
            <select id="artRating" class="form-control">
                <option value="0">Todos</option>
                <option value="4.8">4.8+ estrellas</option>
                <option value="4.5">4.5+ estrellas</option>
                <option value="4.0">4.0+ estrellas</option>
            </select>
        </div>
    </aside>

    <section>
        <div class="catalog-toolbar">
            <span class="results-count" id="artistsCount">${fn:length(applicationScope.musicosList)} artistas encontrados</span>
        </div>

        <div class="cards-grid-3">
            <c:forEach var="m" items="${applicationScope.musicosList}">
                <article class="media-card artist-card"
                         data-id="${m.idMusico}"
                         data-name="${m.nombreArtistico}"
                         data-available="${m.disponible}"
                         data-budget="${m.presupuestoRango}"
                         data-format="${m.tipo}"
                         data-genres="${m.generosTexto}"
                         data-city="${m.ciudad}"
                         data-event="${m.tipoEvento}"
                         data-model="${m.modeloContratacion}"
                         data-rating="${m.rating}"
                         data-reviews="${m.totalResenas}"
                         data-price="${m.precioFormateado}"
                         data-bio="${m.bio}"
                         onclick="openArtistDetail(this)">
                    <div class="card-cover">
                        <img src="${m.fotoUrl}" alt="${m.nombreArtistico}">
                        <span class="badge-float">${m.tipo}</span>
                        <span class="badge-status ${m.disponible ? 'badge-available' : 'badge-limited'}">
                            ${m.disponible ? 'Disponible' : 'Agenda limitada'}
                        </span>
                    </div>
                    <div class="card-body">
                        <h3 class="card-title">${m.nombreArtistico}</h3>
                        <div class="card-meta">${m.genero} • ${m.ciudad} • <strong>${m.rating} ⭐</strong> (${m.totalResenas})</div>
                        <div style="font-size:0.95rem; font-weight:700; color:var(--accent); margin-bottom:10px;">
                            Desde ${m.precioFormateado}
                        </div>
                        <div class="tags-row">
                            <c:forEach var="g" items="${m.generos}">
                                <span class="tag">${g}</span>
                            </c:forEach>
                        </div>
                    </div>
                </article>
            </c:forEach>
        </div>
    </section>
</main>

<div class="modal-backdrop" id="modalArtistDetail">
    <div class="modal-box">
        <div class="modal-header">
            <div>
                <h3 id="aModalName">Nombre Artista</h3>
                <div style="font-size:0.85rem; color:var(--text-secondary);" id="aModalSub"></div>
            </div>
            <button type="button" class="modal-close" onclick="closeModal('modalArtistDetail')">✕</button>
        </div>

        <p id="aModalBio" style="color:var(--text-secondary); font-size:0.92rem; margin-bottom:16px;"></p>

        <div class="tabs-nav">
            <button type="button" class="tab-btn active" onclick="switchTab(this, 'tabServicios')">Servicios</button>
            <button type="button" class="tab-btn" onclick="switchTab(this, 'tabDisponibilidad')">Disponibilidad</button>
            <button type="button" class="tab-btn" onclick="switchTab(this, 'tabResenas')">Reseñas</button>
            <button type="button" class="tab-btn" onclick="switchTab(this, 'tabQr')">Código QR</button>
        </div>

        <div class="tab-pane active" id="tabServicios">
            <div class="service-row">
                <div>
                    <strong>Presentación en vivo (2 sets de 45 min)</strong>
                    <div style="font-size:0.8rem; color:var(--text-muted);">Incluye prueba de sonido</div>
                </div>
                <strong id="aBasePrice" style="color:var(--accent);">$1.200.000</strong>
            </div>
            <div class="service-row">
                <div>
                    <strong>Show evento privado / corporativo</strong>
                    <div style="font-size:0.8rem; color:var(--text-muted);">Duración: 2 horas</div>
                </div>
                <strong style="color:var(--accent);">$2.000.000</strong>
            </div>
            <div class="service-row">
                <div>
                    <strong>Agrupación completa + ingeniero</strong>
                    <div style="font-size:0.8rem; color:var(--text-muted);">Duración: 3 horas</div>
                </div>
                <strong style="color:var(--accent);">$3.000.000</strong>
            </div>
        </div>

        <div class="tab-pane" id="tabDisponibilidad">
            <div style="display:flex; justify-content:space-between; font-size:0.86rem; margin-bottom:8px;">
                <strong>Diciembre 2026</strong>
                <span style="color:var(--accent);">■ Fechas resaltadas disponibles</span>
            </div>
            <div class="calendar-grid">
                <div class="cal-day">1</div><div class="cal-day">2</div><div class="cal-day">3</div>
                <div class="cal-day free">4</div><div class="cal-day free">5</div><div class="cal-day">6</div><div class="cal-day">7</div>
                <div class="cal-day">8</div><div class="cal-day">9</div><div class="cal-day">10</div>
                <div class="cal-day free">11</div><div class="cal-day free">12</div><div class="cal-day">13</div><div class="cal-day">14</div>
                <div class="cal-day">15</div><div class="cal-day">16</div><div class="cal-day">17</div>
                <div class="cal-day free">18</div><div class="cal-day free">19</div><div class="cal-day">20</div><div class="cal-day">21</div>
                <div class="cal-day">22</div><div class="cal-day">23</div><div class="cal-day">24</div>
                <div class="cal-day">25</div><div class="cal-day free">26</div><div class="cal-day free">27</div><div class="cal-day">28</div>
            </div>
        </div>

        <div class="tab-pane" id="tabResenas">
            <div class="service-row" style="flex-direction:column; align-items:flex-start; gap:4px;">
                <strong>La Troja Producciones • ⭐⭐⭐⭐⭐</strong>
                <p style="font-size:0.86rem; color:var(--text-secondary);">Excelente puntualidad, sonido impecable y gran conexión con el público asistente.</p>
            </div>
            <div class="service-row" style="flex-direction:column; align-items:flex-start; gap:4px;">
                <strong>Eventos Caribe S.A. • ⭐⭐⭐⭐⭐</strong>
                <p style="font-size:0.86rem; color:var(--text-secondary);">Cumplieron con todo el rider técnico y superaron nuestras expectativas.</p>
            </div>
        </div>

        <div class="tab-pane" id="tabQr" style="text-align:center; padding:10px 0;">
            <svg width="130" height="130" viewBox="0 0 100 100" style="background:#fff; padding:8px; border-radius:10px;">
                <rect x="10" y="10" width="25" height="25" fill="#09090b"/>
                <rect x="65" y="10" width="25" height="25" fill="#09090b"/>
                <rect x="10" y="65" width="25" height="25" fill="#09090b"/>
                <rect x="42" y="15" width="12" height="12" fill="#09090b"/>
                <rect x="15" y="45" width="20" height="10" fill="#09090b"/>
                <rect x="45" y="42" width="15" height="15" fill="#10b981"/>
                <rect x="68" y="45" width="18" height="12" fill="#09090b"/>
                <rect x="45" y="68" width="14" height="20" fill="#09090b"/>
                <rect x="68" y="70" width="20" height="18" fill="#09090b"/>
            </svg>
            <div id="aQrCodeName" style="font-size:0.82rem; color:var(--accent); margin-top:8px;"></div>
            <div style="font-size:0.78rem; color:var(--text-muted);">Escanea para compartir el portafolio y tarifas</div>
        </div>

        <form action="${pageContext.request.contextPath}/cotizar" method="post" style="margin-top:16px; padding-top:16px; border-top:1px solid var(--border-color);">
            <input type="hidden" name="action" value="cotizar">
            <input type="hidden" name="origin" value="artistas">
            <input type="hidden" name="idMusico" id="aIdMusicoInput">
            <input type="hidden" name="destino" id="aDestinoInput">
            <h4 style="margin-bottom:10px;">Enviar solicitud / contraoferta al mánager</h4>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:10px;">
                <div class="form-group">
                    <label>Fecha del evento</label>
                    <input type="date" name="fecha" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Oferta económica (COP)</label>
                    <input type="number" name="oferta" class="form-control" placeholder="Ej. 1100000" required>
                </div>
            </div>
            <div class="form-group">
                <label>Mensaje directo</label>
                <textarea name="mensaje" class="form-control" rows="2" placeholder="Detalles del venue, horarios o condiciones..." required></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-ghost" onclick="closeModal('modalArtistDetail')">Cancelar</button>
                <button type="submit" class="btn btn-primary">Enviar oferta</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />

</body>
</html>
