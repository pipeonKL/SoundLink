<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer class="footer">
    <div class="container footer-grid">
        <div class="footer-brand">
            <a href="${pageContext.request.contextPath}/index.jsp" class="brand">
                <span class="brand-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M2 10v3"/><path d="M6 6v11"/><path d="M10 3v18"/><path d="M14 8v7"/><path d="M18 5v13"/><path d="M22 10v3"/>
                    </svg>
                </span>
                <span class="brand-text">Sound<span class="brand-accent">Link</span></span>
            </a>
            <p class="footer-desc">
                Conectamos la música en vivo en Colombia. La plataforma que une artistas, venues y productores.
            </p>
            <button type="button" class="btn btn-outline btn-sm" onclick="openModal('modalAnomalia')">
                ⚠️ Reportar anomalía
            </button>
        </div>

        <div class="footer-col">
            <h4>Explorar</h4>
            <ul>
                <li><a href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/venues.jsp">Venues</a></li>
                <li><a href="${pageContext.request.contextPath}/artistas.jsp">Artistas</a></li>
            </ul>
        </div>

        <div class="footer-col">
            <h4>Empresa</h4>
            <ul>
                <li><a href="${pageContext.request.contextPath}/index.jsp#quien-eres">Sobre Nosotros</a></li>
                <li><a href="mailto:contacto@soundlink.com.co">Contacto</a></li>
                <li><a href="${pageContext.request.contextPath}/register.jsp">Únete a la escena</a></li>
            </ul>
        </div>

        <div class="footer-col">
            <h4>Contacto</h4>
            <ul>
                <li><a href="https://wa.me/573004960010" target="_blank" rel="noopener">+57 300 496 0010</a></li>
                <li><a href="mailto:contacto@soundlink.com.co">contacto@soundlink.com.co</a></li>
                <li>Barranquilla / Bogotá, Colombia</li>
            </ul>
        </div>
    </div>

    <div class="container footer-bottom">
        <span>© 2026 SoundLink. Todos los derechos reservados.</span>
        <span>Hecho con 🎵 en Colombia</span>
    </div>
</footer>

<!-- Modal Reportar Anomalía (HU8 / RF36) -->
<div class="modal-backdrop" id="modalAnomalia">
    <div class="modal-box">
        <div class="modal-header">
            <h3>⚠️ Reportar anomalía en el sistema</h3>
            <button type="button" class="modal-close" onclick="closeModal('modalAnomalia')">✕</button>
        </div>
        <form onsubmit="enviarAnomalia(event)">
            <div class="form-group">
                <label>Tipo de incidencia</label>
                <select class="form-control" required>
                    <option value="tecnica">Error técnico en la plataforma</option>
                    <option value="perfil">Información desactualizada de venue o artista</option>
                    <option value="cotizacion">Problema con solicitud o cotización</option>
                </select>
            </div>
            <div class="form-group">
                <label>Descripción detallada</label>
                <textarea class="form-control" rows="4" placeholder="Describe lo ocurrido para que el administrador lo revise..." required></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-ghost" onclick="closeModal('modalAnomalia')">Cancelar</button>
                <button type="submit" class="btn btn-primary">Enviar reporte</button>
            </div>
        </form>
    </div>
</div>

<div class="toast" id="toastMsg"></div>
<script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
