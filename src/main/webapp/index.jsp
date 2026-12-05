<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Papito's Café</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .btn-filtro-cafe {
            --bs-btn-color: #c86d51;
            --bs-btn-bg: #FFFFFF;
            --bs-btn-border-color: rgba(43, 30, 22, 0.15);
            --bs-btn-hover-color: #3c2a21;
            --bs-btn-hover-bg: #FFFFFF;
            --bs-btn-hover-border-color: #3c2a21;
            --bs-btn-active-color: #FFFFFF;
            --bs-btn-active-bg: #3c2a21;
            --bs-btn-active-border-color: #3c2a21;
            transition: all 0.2s ease-in-out;
        }

        .btn-filtro-cafe.active:hover {
            background-color: #3c2a21 !important;
            color: #FFFFFF !important;
            border-color: #3c2a21 !important;
        }

        .btn-filtro-cafe:hover {
            background-color: #ffffff;
            color: #3c2a21 !important;
            border-color: #ffffff;
        }
    </style>
</head>
<body>
<!-- Barra superior -->
<div id="barraSuperior" class="sticky-top">
    <jsp:include page="Plantillas/topBar.jsp" />
</div>

<!-- Cuerpo de la pagina -->
<div class="container-fluid px-0">
    <div class="row g-0" style="min-height: 600px;">
        <!-- Lado izq -->
        <div class="col-lg-6 d-flex flex-column justify-content-center align-items-start p-5 ps-lg-5" style="background-color: #3c2a21;">
            <div class="py-4 ps-lg-5 ms-lg-3">
                <h5 class="text-uppercase mb-3" style="color: #EBBBA1; font-family: 'Playfair Display', serif; letter-spacing: 0.15em; font-size: 0.85rem;">
                    Bienvenido a Papito's
                </h5>
                <h1 class="display-4 fw-bold mb-4" style="color: #f5ebe0; font-family: 'Playfair Display', serif; line-height: 1.1;">
                    Buen cafe <br>
                    <span class="fst-italic" style="color: #EBBBA1;">Cero espera.</span>
                </h1>
                <p class="mb-4 pb-2" style="color: #f5ebe0; font-family: system-ui, -apple-system, sans-serif; font-size: 1.05rem; line-height: 1.65; max-width: 430px;">
                    Mira nuestro menú. ¿Te gustaría pedir algo? ¡Crea una cuenta y haz tu pedido desde aquí!
                </p>
                <div class="mb-4">
                    <a href="" class="btn rounded-4 d-inline-flex align-items-center gap-4 px-4 py-3 fw-semibold" style="background-color: #f5ebe0; color: #3c2a21; font-family: system-ui, -apple-system, sans-serif;">
                        <span>Crear cuenta</span>
                        <span>&rarr;</span>
                    </a>
                </div>
                <a href="${pageContext.request.contextPath}/usuario?action=iniciar" class="text-decoration-none pb-1" style="color: #f5ebe0; font-family: system-ui, -apple-system, sans-serif; font-size: 0.9rem; border-bottom: 1px solid rgba(245, 235, 224, 0.4);">
                    Ya tienes cuenta? inicia aqui
                </a>
            </div>
        </div>

        <!-- Lado drcho -->
        <div class="col-lg-6 position-relative" style="min-height: 500px;">
            <img class="w-100 h-100 position-absolute top-0 start-0" src="imgStaticas/croassantLate.png" style="object-fit: cover;">
            <!-- Difuminado -->
            <div class="position-absolute top-0 start-0 w-100 h-100"
                 style="background: linear-gradient(to right, #3c2a21 0%, transparent 25%);">
            </div>
            <!-- Tarjeta de calificacion -->
            <div class="rounded-4 bg-white position-absolute bottom-0 start-0 ms-4 ms-lg-5 mb-4 mb-lg-5 px-4 py-3 z-1 shadow-sm">
                <div class="d-flex align-items-center gap-3">
                    <h3 class="mb-0 fw-bold" style="font-family: 'Playfair Display', serif; color: #3c2a21;">4.6</h3>
                    <div>
                        <div style="color: #c86d51; font-size: 0.85rem; letter-spacing: 0.1em;">★★★★★</div>
                        <p class="mb-0 text-muted" style="font-size: 0.85rem;">Croassaint y Capuccino late</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Sección del Menú -->
<div class="container-fluid py-5" style="background-color: #fff3df">
    <div class="text-center">
        <h2 style="font-family: 'Playfair Display', serif; font-weight: 700;">Explora nuestro menu</h2>
    </div>

    <div class="d-flex justify-content-center flex-wrap gap-2 my-4">
        <a href="${pageContext.request.contextPath}/productos?action=todo"
           class="btn rounded-pill px-4 btn-filtro-cafe ${empty param.categoria ? 'active' : ''}">Todo</a>
        <a href="${pageContext.request.contextPath}/productos?action=todo&categoria=cafe"
           class="btn rounded-pill px-4 btn-filtro-cafe ${param.categoria == 'cafe' ? 'active' : ''}">Café</a>
        <a href="${pageContext.request.contextPath}/productos?action=todo&categoria=pan"
           class="btn rounded-pill px-4 btn-filtro-cafe ${param.categoria == 'pan' ? 'active' : ''}">Panadería</a>
    </div>

    <div class="container">
        <div class="row g-4">
            <c:choose>
                <c:when test="${not empty listp and listp.inicio != null}">
                    <c:forEach var="p" items="${listp.iterator}">
                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card h-100 border-0 rounded-4 shadow-sm overflow-hidden">
                                <img src="${p.img}" class="card-img-top" alt="${p.nombre}" style="height: 220px; object-fit: cover;">
                                <div class="card-body d-flex flex-column p-4">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <h5 class="card-title fw-bold mb-0" style="font-family: 'Playfair Display', serif; color: #3c2a21;">
                                                ${p.nombre}
                                        </h5>
                                        <span class="fw-bold fs-5" style="color: #c86d51;">
                                                $${p.precio}
                                            </span>
                                    </div>
                                    <p class="card-text text-muted small flex-grow-1 mb-3">
                                            ${p.desc}
                                    </p>
                                    <span class="badge rounded-pill align-self-start px-3 py-2" style="background-color: #f5ebe0; color: #3c2a21;">
                                            ${p.categoria}
                                    </span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>

                <c:otherwise>
                    <div class="col-12 text-center text-secondary fs-5 py-4">
                        <c:out value="${mensajeVacio}" default="No hay productos disponibles en el menú." />
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>