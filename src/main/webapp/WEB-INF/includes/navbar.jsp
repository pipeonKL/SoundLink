<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    String uri = request.getRequestURI();
    String pageName = uri.substring(uri.lastIndexOf("/") + 1);
%>
<header class="navbar">
    <div class="container navbar-inner">
        <a href="${pageContext.request.contextPath}/index.jsp" class="brand">
            <span class="brand-icon">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M2 10v3"/><path d="M6 6v11"/><path d="M10 3v18"/><path d="M14 8v7"/><path d="M18 5v13"/><path d="M22 10v3"/>
                </svg>
            </span>
            <span class="brand-text">Sound<span class="brand-accent">Link</span></span>
        </a>

        <button class="nav-toggle" id="navToggle" aria-label="Abrir menú">☰</button>

        <nav class="nav-links" id="navLinks">
            <a href="${pageContext.request.contextPath}/index.jsp" class="nav-link <%= (pageName.isEmpty() || pageName.equals("index.jsp")) ? "active" : "" %>">Home</a>
            <a href="${pageContext.request.contextPath}/venues.jsp" class="nav-link <%= pageName.equals("venues.jsp") ? "active" : "" %>">Venues</a>
            <a href="${pageContext.request.contextPath}/artistas.jsp" class="nav-link <%= pageName.equals("artistas.jsp") ? "active" : "" %>">Artistas</a>
        </nav>

        <div class="nav-actions" id="navActions">
            <c:choose>
                <c:when test="${not empty sessionScope.usuarioSesion}">
                    <div class="user-pill">
                        <span class="user-dot"></span>
                        <span class="user-name">${sessionScope.usuarioSesion.nombre}</span>
                        <span class="user-role">${sessionScope.usuarioSesion.rol}</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/auth?action=logout" class="btn btn-ghost btn-sm">Salir</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-ghost">Entrar</a>
                    <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary">Registrarse</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>
