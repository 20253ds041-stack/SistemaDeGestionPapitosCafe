<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 11/14/2026
  Time: 6:46 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    html {
        overflow-y: scroll;
        scrollbar-gutter: stable;
    }
</style>

<!-- Barra superior -->
<nav class="navbar navbar-expand-lg border-bottom" style="background-color: #FAF8F5">
    <div class="container d-flex align-items-center">
        <!-- Logo fijo a la izquierda -->
        <a class="navbar-brand d-flex align-items-center gap-3 py-0 my-0 me-0"
           href="${pageContext.request.contextPath}/usuario?action=inicio">
            <img src="${pageContext.request.contextPath}/imgStaticas/papitosLogos.png"
                 alt="Logo The Papito's"
                 style="width: 100px; height: 100px; object-fit: contain;">
            <div class="d-flex flex-column">
                <h3 class="mb-0" style="color: #2B1E16; font-family: 'Playfair Display', Georgia, serif; font-weight: 700; line-height: 1.1;">
                    The Papito's
                </h3>
                <span style="color: #c86d51; font-weight: 500; letter-spacing: 0.15em; line-height: 1.2;">
                    CAFE
                </span>
            </div>
        </a>

        <!-- ms-auto empuja este bloque al extremo derecho sin mover el logo -->
        <c:if test="${not empty sessionScope.usuarioLogueado}">
            <div class="ms-auto d-flex align-items-center gap-3">

                <a href="${pageContext.request.contextPath}/usuario?action=cerrarSesion"
                   class="btn rounded-4 px-3 py-2 fw-semibold d-inline-flex align-items-center gap-2"
                   style="background-color: #F3EAE0; color: #3C2A21; border: 1px solid rgba(43, 30, 22, 0.15); font-size: 0.88rem;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                        <path fill-rule="evenodd" d="M10 12.5a.5.5 0 0 1-.5.5h-8a.5.5 0 0 1-.5-.5v-9a.5.5 0 0 1 .5-.5h8a.5.5 0 0 1 .5.5v2a.5.5 0 0 0 1 0v-2A1.5 1.5 0 0 0 9.5 2h-8A1.5 1.5 0 0 0 0 3.5v9A1.5 1.5 0 0 0 1.5 14h8a1.5 1.5 0 0 0 1.5-1.5v-2a.5.5 0 0 0-1 0z"/>
                        <path fill-rule="evenodd" d="M15.854 8.354a.5.5 0 0 0 0-.708l-3-3a.5.5 0 0 0-.708.708L14.293 7.5H5.5a.5.5 0 0 0 0 1h8.793l-2.147 2.146a.5.5 0 0 0 .708.708z"/>
                    </svg>
                    Cerrar sesión
                </a>
            </div>
        </c:if>
    </div>
</nav>