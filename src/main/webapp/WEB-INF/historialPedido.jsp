<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Historial de Pedidos - The Papito's Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .badge-pendiente { background-color: #FFF3CD; color: #856404; }
        .badge-preparando { background-color: #F3EAE0; color: #B86449; }
        .badge-listo { background-color: #D1E7DD; color: #0F5132; }
        .badge-entregado { background-color: #E2E3E5; color: #3C2A21; }
    </style>
</head>
<body style="background-color: #FAF8F5;">
<!-- Barra superior -->
<div id="barraSuperior" class="sticky-top">
    <jsp:include page="../Plantillas/topBar.jsp" />
</div>

<div class="container py-5" style="max-width: 900px;">
    <!-- Encabezado -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end mb-4 pb-2">
        <div>
            <p class="mb-1 text-uppercase fw-semibold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                TU ACTIVIDAD EN PAPITO'S
            </p>
            <h1 class="fw-bold mb-0" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.35rem;">
                Historial de pedidos.
            </h1>
        </div>
        <a href="${pageContext.request.contextPath}/productos?action=todo"
           class="btn rounded-4 px-4 py-2 fw-semibold mt-3 mt-md-0"
           style="background-color: #3C2A21; color: #FAF8F5; font-size: 0.9rem;">
            + Nuevo pedido
        </a>
    </div>

    <!-- Lista de Pedidos (del más reciente al más antiguo) -->
    <c:choose>
        <c:when test="${not empty historialPedidos and !historialPedidos.vacia}">
            <div class="d-flex flex-column gap-3">
                <c:forEach var="ped" items="${historialPedidos.iterator}">
                    <div class="card border-0 rounded-4 shadow-sm p-4 bg-white">
                        <div class="row align-items-center g-3">
                            <!-- Folio y Fecha -->
                            <div class="col-md-4">
                                    <span class="text-uppercase fw-semibold d-block mb-1" style="color: #B86449; font-size: 0.75rem; letter-spacing: 0.08em;">
                                        PEDIDO #${ped.id}
                                    </span>
                                <h5 class="fw-bold mb-1" style="color: #2B1E16; font-family: 'Playfair Display', serif;">
                                        ${ped.fecha}
                                </h5>
                                <p class="text-muted small mb-0">
                                    Sucursal: <strong>${ped.nombreSucursal}</strong>
                                </p>
                            </div>

                            <!-- Resumen de productos -->
                            <div class="col-md-4">
                                <p class="text-muted small mb-1">Resumen del pedido:</p>
                                <p class="mb-0 fw-medium" style="color: #3C2A21; font-size: 0.92rem;">
                                        ${ped.resumenProductos}
                                </p>
                            </div>

                            <!-- Estado y Total -->
                            <div class="col-md-4 d-flex flex-md-column justify-content-between align-items-md-end">
                                    <span class="badge rounded-pill px-3 py-2 fw-semibold mb-md-2
                                        ${ped.estado == 'Pendiente' ? 'badge-pendiente' :
                                          ped.estado == 'Preparando' ? 'badge-preparando' :
                                          ped.estado == 'Listo' ? 'badge-listo' : 'badge-entregado'}">
                                            ${ped.estado} </span> <div class="text-end"> <span class="text-muted small d-block">Total pagado</span> <span class="fw-bold fs-4" style="color: #3C2A21; font-family: 'Playfair Display', serif;"> $${ped.total}
                                        </span>
                            </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>

        <c:otherwise>
            <div class="card border-0 rounded-4 shadow-sm p-5 text-center bg-white">
                <h4 class="fw-bold mb-2" style="color: #2B1E16; font-family: 'Playfair Display', serif;">
                    Aún no tienes pedidos registrados
                </h4>
                <p class="text-muted mb-4">
                    Explora nuestro menú y realiza tu primer pedido sin hacer fila.
                </p>
                <div>
                    <a href="${pageContext.request.contextPath}/productos?action=todo"
                       class="btn rounded-4 px-4 py-3 fw-semibold"
                       style="background-color: #3C2A21; color: #FAF8F5;">
                        Ir al menú
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>