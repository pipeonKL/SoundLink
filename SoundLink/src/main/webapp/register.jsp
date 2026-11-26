<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrarse | SoundLink</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
</head>
<body>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<main class="auth-wrapper">
    <div class="auth-card">
        <span class="auth-eyebrow">Registro</span>
        <h1>Crear cuenta en SoundLink</h1>
        <p class="auth-sub">Selecciona tu perfil y completa los datos para unirte a la plataforma de música en vivo en Colombia.</p>

        <form action="${pageContext.request.contextPath}/auth" method="post">
            <input type="hidden" name="action" value="register">
            <input type="hidden" name="rol" id="rolInput" value="Cliente / Venue">

            <div class="form-group">
                <label>¿Qué rol cumples en la escena musical?</label>
                <div class="role-selector">
                    <div class="role-option selected" onclick="selectRole(this, 'Cliente / Venue')">
                        <span class="r-emoji">🏟️</span>
                        <span class="r-name">Cliente / Venue</span>
                    </div>
                    <div class="role-option" onclick="selectRole(this, 'Músico Independiente')">
                        <span class="r-emoji">🎸</span>
                        <span class="r-name">Músico</span>
                    </div>
                    <div class="role-option" onclick="selectRole(this, 'Mánager / Agrupación')">
                        <span class="r-emoji">🎛️</span>
                        <span class="r-name">Mánager</span>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="regNombre">Nombre visible</label>
                <input type="text" id="regNombre" name="nombre" class="form-control" placeholder="Ej. Son Caribe / La Troja" required>
            </div>

            <div class="form-group">
                <label for="regCorreo">Correo electrónico</label>
                <input type="email" id="regCorreo" name="correo" class="form-control" placeholder="nombre@ejemplo.com" required>
            </div>

            <div class="form-group">
                <label for="regPass">Contraseña</label>
                <div class="password-wrap">
                    <input type="password" id="regPass" name="contrasena" class="form-control" placeholder="Mínimo 6 caracteres" minlength="6" required>
                    <button type="button" class="password-toggle" onclick="togglePassword('regPass', this)">Ver</button>
                </div>
            </div>

            <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top:8px;">Crear cuenta</button>

            <p class="legal-note">
                Al crear tu cuenta aceptas nuestros <a href="javascript:void(0)">Términos y Condiciones</a> y nuestra
                <a href="javascript:void(0)">Política de Privacidad</a>. Tus datos serán tratados conforme a la Ley 1581 de 2012.
            </p>
        </form>

        <div class="auth-footer-link">
            ¿Ya tienes cuenta? <a href="${pageContext.request.contextPath}/login.jsp">Inicia sesión</a>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/includes/footer.jsp" />

</body>
</html>
