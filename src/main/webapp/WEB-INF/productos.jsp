<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 11/18/2026
  Time: 5:45 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>The Papito's - Menú</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background-color: #FAF8F5; color: #2B1E16; }
        .fuente-titulo { font-family: 'Playfair Display', Georgia, serif; }
        .texto-terracota { color: #c86d51; }
        .caja-blanca { background: #fff; border: 1px solid rgba(43, 30, 22, 0.12); border-radius: 1rem; }
        .tab-btn {
            background: none; border: none; border-bottom: 2px solid transparent;
            color: #6c635b; font-weight: 500; padding: 0.5rem 1rem;
        }
        .tab-btn.active, .tab-btn:hover {
            color: #2B1E16; font-weight: 700; border-bottom-color: #9e583c;
        }
        .opcion-sucursal { border-radius: 0.85rem; cursor: pointer; }
        .opcion-sucursal:hover { background-color: #FAF8F5; }
        .opcion-sucursal.activa { background-color: #F7EAE6; }
        .opcion-sucursal .check-icon { display: none; color: #3a7d44; }
        .opcion-sucursal.activa .check-icon { display: inline-block; }
        .btn-historial {
            background-color: #fff;
            color: #3C2A21;
            border: 1px solid rgba(43, 30, 22, 0.15);
            transition: all 0.2s ease-in-out;
        }
        .btn-historial:hover {
            background-color: #3C2A21;
            color: #FAF8F5;
            border-color: #3C2A21;
        }
    </style>
</head>
<body>
<div id="barraSuperior" class="sticky-top" style="z-index: 1020;">
    <jsp:include page="../Plantillas/topBar.jsp"/>
</div>

<!-- Cuerpo de la página -->
<div class="container-fluid px-0">
    <div class="row g-0 min-vh-100">

        <!-- Lado izquierdo-->
        <div class="col-lg-8 p-4 p-lg-5 border-end" style="background-color: #FAF8F5;">
            <div class="row g-3 align-items-center mb-5">
                <div class="col-md-7">
                    <input type="text" class="form-control caja-blanca px-3 py-2 shadow-none" style="height: 50px;"
                           placeholder="Buscar café, panadería...">
                </div>
                <div class="col-md-5">
                    <div class="caja-blanca px-3 py-1 d-flex flex-column justify-content-center" style="height: 50px;">
                        <small class="texto-terracota fw-bold d-block" style="font-size: 0.65rem; line-height: 1;">PIDIENDO DESDE</small>
                        <select class="form-select border-0 shadow-none p-0 fw-bold bg-transparent" style="font-size: 0.9rem;">
                            <option class="tab-btn" value="1">Papito's Centro</option>
                            <option class="tab-btn" value="2">Papito's Norte</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Encabezado y botón de Historial de pedidos -->
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end gap-3">
                <div>
                    <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                        Buenos días, ${sessionScope.usuarioLogueado.nombre} ${sessionScope.usuarioLogueado.apellidos}
                    </small>
                    <h1 class="fuente-titulo fw-bold display-5 mt-1 mb-2">
                        El mejor café <span class="fst-italic texto-terracota">para ti</span>
                    </h1>
                    <p class="text-muted mb-0">Recién preparado. Listo cuando tú lo estés.</p>
                </div>

                <div>
                    <a href="${pageContext.request.contextPath}/pedidos?action=historial"
                       class="btn btn-historial rounded-4 px-4 py-2 fw-semibold d-inline-flex align-items-center gap-2 shadow-sm"
                       style="font-size: 0.9rem;">
                        <span>Historial de pedidos</span>
                        <span>&rarr;</span>
                    </a>
                </div>
            </div>

            <!-- Pestañas -->
            <div class="d-flex gap-3 border-bottom mt-4 mb-4">
                <button type="button" class="tab-btn active" onclick="cambiarTab(this)">Café</button>
                <button type="button" class="tab-btn" onclick="cambiarTab(this)">Panadería</button>
            </div>
            <div class="container">
                <div class="row g-4">
                    <c:choose>
                        <c:when test="${not empty listp and not empty listp.iterator}">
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

        <!-- Lado derecho-->
        <div class="col-lg-4 bg-white p-4 p-lg-5">
            <div class="sticky-top" style="top: 110px; z-index: 100;">
                <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                    Tu orden
                </small>
                <h3 class="fuente-titulo fw-bold mt-1 mb-3">
                    Carrito <span class="badge rounded-pill fs-6" style="background-color: #c86d51;">0</span>
                </h3>
                <div class="p-3 rounded-4" style="background-color: #F4ECE4;">
                    <strong class="d-block mb-1" style="font-size: 0.9rem;">Evita la fila</strong>
                    <small class="text-muted">Recoge tu orden en tu sucursal más cercana en unos 10 minutos.</small>
                </div>
                <div>

                </div>
                <hr class="my-3" style="opacity: 0.12;">

                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted" style="font-size: 0.9rem;">Subtotal</span>
                    <span class="fw-semibold" style="font-size: 0.9rem;">$0.00</span>
                </div>

                <div class="d-flex justify-content-between align-items-center mt-3 mb-4 pt-2 border-top">
                    <span class="fw-bold fs-5">Total</span>
                    <span class="fw-bold fs-4 texto-terracota">$0.00</span>
                </div>

                <form action="PedidoServlet" method="POST">
                    <button type="submit" class="btn w-100 rounded-4 py-3 px-4 fw-semibold d-flex justify-content-between align-items-center"
                            style="background-color: #3C2A21; color: #FAF8F5;">
                        <span>Confirmar pedido · $0.00</span>
                        <span>&rarr;</span>
                    </button>
                </form>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function cambiarTab(btn) {
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
    }
</script>
</body>
</html>