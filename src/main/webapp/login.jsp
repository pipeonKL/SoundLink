<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Entrar | SoundLink</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
</head>
<body>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<main class="auth-wrapper">
    <div class="auth-card">
        <span class="auth-eyebrow">Acceso</span>
        <h1>Entrar a SoundLink</h1>
        <p class="auth-sub">Accede con tu correo para gestionar tu perfil.</p>

        <c:if test="${param.error eq 'credenciales'}">
            <div class="alert-error">Correo o contraseña incorrectos. Verifica tus datos e intenta de nuevo.</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/auth" method="post">
            <input type="hidden" name="action" value="login">

            <div class="form-group">
                <label for="loginCorreo">Correo</label>
                <input type="email" id="loginCorreo" name="correo" class="form-control" placeholder="tu@correo.com" required>
            </div>

            <div class="form-group">
                <div style="display:flex; justify-content:space-between; align-items:center;">
                    <label for="loginPass">Contraseña</label>
                    <a href="javascript:void(0)" onclick="openModal('modalRecuperar')" style="font-size:0.8rem; color:var(--accent);">¿Olvidaste tu contraseña?</a>
                </div>
                <div class="password-wrap">
                    <input type="password" id="loginPass" name="contrasena" class="form-control" placeholder="••••••••" required>
                    <button type="button" class="password-toggle" onclick="togglePassword('loginPass', this)">Ver</button>
                </div>
            </div>

            <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top:8px;">Entrar</button>
        </form>

        <div class="auth-footer-link">
            ¿Aún no tienes cuenta? <a href="${pageContext.request.contextPath}/register.jsp">Crear cuenta nueva</a>
        </div>
    </div>
</main>

<div class="modal-backdrop" id="modalRecuperar">
    <div class="modal-box" style="max-width:420px;">
        <div class="modal-header">
            <h3>Recuperar contraseña</h3>
            <button type="button" class="modal-close" onclick="closeModal('modalRecuperar')">✕</button>
        </div>
        <form onsubmit="event.preventDefault(); closeModal('modalRecuperar'); showToast('📧 Enlace de recuperación enviado a tu correo');">
            <p style="font-size:0.88rem; color:var(--text-secondary); margin-bottom:14px;">
                Ingresa el correo asociado a tu cuenta y te enviaremos instrucciones para restablecer tu clave.
            </p>
            <div class="form-group">
                <label>Correo electrónico</label>
                <input type="email" class="form-control" placeholder="tu@correo.com" required>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-ghost" onclick="closeModal('modalRecuperar')">Cancelar</button>
                <button type="submit" class="btn btn-primary">Enviar enlace</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />

</body>
</html>
