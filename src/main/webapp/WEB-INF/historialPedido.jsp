<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Historial de Pedidos - The Papito's Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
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
               class="btn rounded-4 px-4 py-2 fw-semibold"
               style="background-color: #3C2A21; color: #FAF8F5; font-size: 0.9rem;">
                + Nuevo pedido
            </a>
        </div>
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
                                        ${ped.estado}
                                </span>
                                <div class="text-end">
                                    <span class="text-muted small d-block">Total pagado</span>
                                    <span class="fw-bold fs-4" style="color: #3C2A21; font-family: 'Playfair Display', serif;">
                                        $${ped.total}
                                    </span>
                                </div>

                                <button type="button"
                                        class="btn btn-sm rounded-3 px-3 py-1 fw-semibold mt-2"
                                        style="background-color: #F3EAE0; color: #3C2A21; border: 1px solid #D5C5B3; font-size: 0.82rem;"
                                        data-bs-toggle="modal"
                                        data-bs-target="#modalTicket"
                                        data-id="${ped.id}"
                                        data-fecha="${ped.fecha}"
                                        data-sucursal="${ped.nombreSucursal}"
                                        data-resumen="${ped.resumenProductos}"
                                        data-total="${ped.total}"
                                        data-pago="${ped.pago}"
                                        data-estado="${ped.estado}">
                                    Ver Ticket
                                </button>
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

<!-- Modal -->
<div class="modal fade" id="modalTicket" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 380px;">
        <div class="modal-content border-0 rounded-4 shadow" style="font-family: 'Courier New', monospace;">
            <div class="modal-header border-0 pb-0">
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body px-4 pt-0 pb-4" id="areaImpresionTicket">
                <div class="text-center">
                    <h5 class="fw-bold mb-1">THE PAPITO'S CAFE</h5>
                    <p class="small mb-1" id="tkSucursal"></p>
                    <small class="text-muted d-block" id="tkFolio"></small>
                    <small class="text-muted d-block" id="tkFecha"></small>
                </div>

                <hr style="border-top: 1px dashed #333;">

                <div class="mb-2">
                    <small class="text-muted d-block mb-1">Detalle del pedido:</small>
                    <div id="tkProductos" class="small fw-semibold"></div>
                </div>

                <hr style="border-top: 1px dashed #333;">

                <div class="d-flex justify-content-between fw-bold fs-6">
                    <span>TOTAL PAGADO:</span>
                    <span id="tkTotal"></span>
                </div>
                <div class="d-flex justify-content-between small mt-1">
                    <span>Método de pago:</span>
                    <span id="tkPago"></span>
                </div>
                <div class="d-flex justify-content-between small">
                    <span>Estado:</span>
                    <span id="tkEstado"></span>
                </div>

                <hr style="border-top: 1px dashed #333;">
                <p class="text-center small mb-0">¡Gracias por tu preferencia!</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const modalTicket = document.getElementById('modalTicket');
        if (!modalTicket) return;

        modalTicket.addEventListener('show.bs.modal', function (event) {
            const boton = event.relatedTarget;
            if (!boton) return;

            document.getElementById('tkFolio').textContent = 'PEDIDO #' + (boton.getAttribute('data-id') || '');
            document.getElementById('tkFecha').textContent = 'Fecha: ' + (boton.getAttribute('data-fecha') || '');
            document.getElementById('tkSucursal').textContent = boton.getAttribute('data-sucursal') || '';
            document.getElementById('tkTotal').textContent = '$' + (boton.getAttribute('data-total') || '0.0');
            document.getElementById('tkPago').textContent = boton.getAttribute('data-pago') || '';
            document.getElementById('tkEstado').textContent = boton.getAttribute('data-estado') || '';

            const resumen = boton.getAttribute('data-resumen') || '';
            const contenedorProd = document.getElementById('tkProductos');
            const lineas = resumen.split(', ');
            let htmlProductos = '';
            for (let i = 0; i < lineas.length; i++) {
                htmlProductos += '<div class="py-1">' + lineas[i] + '</div>';
            }
            contenedorProd.innerHTML = htmlProductos;
        });

        if (new URLSearchParams(window.location.search).get('nuevoTicket') === 'true') {
            const primerBoton = document.querySelector('[data-bs-target="#modalTicket"]');
            if (primerBoton) primerBoton.click();
        }
    });
</script>
</body>
</html>