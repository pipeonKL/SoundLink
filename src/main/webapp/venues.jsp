<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Venues | SoundLink</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
</head>
<body>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<section class="page-header">
    <div class="container">
        <h1 class="section-title">Venues y Escenarios</h1>
        <p class="section-subtitle">Descubre bares, clubes y espacios abiertos a música en vivo en Colombia</p>
    </div>
</section>

<main class="container catalog-layout">
    <aside class="filters-panel" id="venuesFilters">
        <div class="filters-header">
            <strong>Filtros</strong>
            <button type="button" class="btn btn-ghost btn-sm" onclick="resetVenueFilters()">Limpiar</button>
        </div>

        <div class="filter-group">
            <label class="filter-title">Buscar por nombre</label>
            <input type="text" id="venueSearch" class="form-control" placeholder="Ej. Cantina 15, La Troja...">
        </div>

        <div class="filter-group">
            <label class="filter-title">Ciudad</label>
            <select id="venueCity" class="form-control">
                <option value="">Todas las ciudades</option>
                <option value="Barranquilla">Barranquilla</option>
                <option value="Bogotá">Bogotá</option>
                <option value="Cali">Cali</option>
                <option value="Cartagena">Cartagena</option>
                <option value="Chía">Chía</option>
                <option value="Medellín">Medellín</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Tipo de espacio</label>
            <select id="venueType" class="form-control">
                <option value="">Todos</option>
                <option value="Bar">🍺 Bar</option>
                <option value="Club">🎉 Club</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Aforo</label>
            <select id="venueCapacity" class="form-control">
                <option value="">Cualquier aforo</option>
                <option value="mediano">Mediano (100 - 350)</option>
                <option value="masivo">Masivo (600+)</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Género musical</label>
            <select id="venueGenre" class="form-control">
                <option value="">Todos los géneros</option>
                <option value="Rock">Rock</option>
                <option value="Salsa">Salsa</option>
                <option value="Electrónica">Electrónica</option>
                <option value="Vallenato">Vallenato</option>
                <option value="Pop">Pop</option>
                <option value="Jazz">Jazz</option>
                <option value="Acústico">Acústico</option>
                <option value="Indie">Indie</option>
                <option value="Metal">Metal</option>
                <option value="Cumbia">Cumbia</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Modalidad de acuerdo</label>
            <select id="venueModality" class="form-control">
                <option value="">Todas las modalidades</option>
                <option value="Garantía Fija">Garantía Fija</option>
                <option value="Porcentaje de Taquilla">Porcentaje de Taquilla</option>
                <option value="Evento Patrocinado">Evento Patrocinado</option>
                <option value="Autogestión del Artista">Autogestión del Artista</option>
                <option value="Alquiler del Espacio">Alquiler del Espacio</option>
                <option value="Propinas o Donaciones">Propinas o Donaciones</option>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-title">Equipamiento técnico</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Backline"> Backline</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Sistema de Sonido"> Sistema de Sonido</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Iluminación"> Iluminación</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Escenario"> Escenario</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Camerino"> Camerino</label>
            <label class="filter-check"><input type="checkbox" class="venue-equip-check" value="Parqueadero"> Parqueadero</label>
        </div>
    </aside>

    <section>
        <div class="catalog-toolbar">
            <span class="results-count" id="venuesCount">${fn:length(applicationScope.venuesList)} venues encontrados</span>
        </div>

        <div class="cards-grid-3">
            <c:forEach var="v" items="${applicationScope.venuesList}">
                <article class="media-card venue-card"
                         data-name="${v.nombre}"
                         data-city="${v.ciudad}"
                         data-location="${v.ubicacion}"
                         data-type="${v.tipo}"
                         data-aforo="${v.aforo}"
                         data-capacity="${v.categoriaAforo}"
                         data-modality="${v.modalidad}"
                         data-desc="${v.descripcion}"
                         data-genres="${v.generosTexto}"
                         data-equip="${v.equipamientoTexto}"
                         onclick="openVenueDetail(this)">
                    <div class="card-cover">
                        <img src="${v.fotoUrl}" alt="${v.nombre}">
                        <span class="badge-float">${v.tipo eq 'Bar' ? '🍺 Bar' : '🎉 Club'}</span>
                    </div>
                    <div class="card-body">
                        <h3 class="card-title">${v.nombre}</h3>
                        <div class="card-meta">${v.ubicacion} • <strong>${v.aforo} personas</strong></div>
                        <div class="tags-row">
                            <c:forEach var="g" items="${v.generos}" begin="0" end="2">
                                <span class="tag">${g}</span>
                            </c:forEach>
                            <c:if test="${fn:length(v.generos) > 3}">
                                <span class="tag tag-accent">+${fn:length(v.generos) - 3}</span>
                            </c:if>
                        </div>
                    </div>
                </article>
            </c:forEach>
        </div>
    </section>
</main>

<div class="modal-backdrop" id="modalVenueDetail">
    <div class="modal-box">
        <div class="modal-header">
            <div>
                <h3 id="vModalTitle">Nombre del Venue</h3>
                <div style="font-size:0.85rem; color:var(--text-secondary);" id="vModalMeta"></div>
            </div>
            <button type="button" class="modal-close" onclick="closeModal('modalVenueDetail')">✕</button>
        </div>

        <p id="vModalDesc" style="color:var(--text-secondary); margin-bottom:16px;"></p>

        <div class="service-row">
            <span>Modalidad de contratación</span>
            <strong id="vModalMod" style="color:var(--accent);"></strong>
        </div>
        <div class="service-row">
            <span>Equipamiento incluido</span>
            <strong id="vModalEquip" style="font-size:0.86rem; text-align:right;"></strong>
        </div>
        <div class="service-row">
            <span>Géneros habituales</span>
            <span id="vModalGenres" style="font-size:0.86rem; color:var(--text-secondary);"></span>
        </div>

        <form action="${pageContext.request.contextPath}/cotizar" method="post" style="margin-top:18px; padding-top:16px; border-top:1px solid var(--border-color);">
            <input type="hidden" name="action" value="cotizar">
            <input type="hidden" name="origin" value="venues">
            <input type="hidden" name="destino" id="vDestinoInput">
            <h4 style="margin-bottom:10px;">Proponer fecha para tocar en este venue</h4>
            <div class="form-group">
                <label>Fecha tentativa</label>
                <input type="date" name="fecha" class="form-control" required>
            </div>
            <div class="form-group">
                <label>Propuesta artística / enlace de portafolio</label>
                <textarea name="mensaje" class="form-control" rows="2" placeholder="Cuéntale al venue sobre tu banda o proyecto..." required></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-ghost" onclick="closeModal('modalVenueDetail')">Cerrar</button>
                <button type="submit" class="btn btn-primary">Enviar propuesta</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />

</body>
</html>
