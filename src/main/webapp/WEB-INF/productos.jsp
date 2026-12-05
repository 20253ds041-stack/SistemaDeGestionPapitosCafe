<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>The Papito's - Menú</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,600;1,700&display=swap" rel="stylesheet">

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
        .btn-cafe { background-color: #3C2A21; color: #FAF8F5; border: none; }
        .btn-cafe:hover { background-color: #2B1E16; color: #FAF8F5; }
    </style>
</head>
<body>
<div id="barraSuperior" class="sticky-top" style="z-index: 1020;">
    <jsp:include page="../Plantillas/topBar.jsp"/>
</div>

<div class="container-fluid px-0">
    <div class="row g-0 min-vh-100">

        <!-- Lado izquierdo -->
        <div class="col-lg-8 p-4 p-lg-5 border-end" style="background-color: #FAF8F5;">
            <div class="row g-3 align-items-center mb-5">

                <!-- Buscador + Botón Buscar (Búsqueda binaria) -->
                <div class="col-md-6">
                    <form action="${pageContext.request.contextPath}/productos" method="GET" class="d-flex gap-2">
                        <input type="hidden" name="idSucursal" value="${not empty idSucursalSeleccionada ? idSucursalSeleccionada : 1}">
                        <input type="text" name="buscar" value="${textoBuscado}"
                               class="form-control caja-blanca px-3 py-2 shadow-none" style="height: 50px;"
                               placeholder="Buscar café, panadería...">
                        <button type="submit" class="btn btn-cafe rounded-4 px-4 fw-semibold" style="height: 50px;">
                            Buscar
                        </button>
                    </form>
                </div>

                <!-- Sucursales + Botón Ir -->
                <div class="col-md-6">
                    <form action="${pageContext.request.contextPath}/productos" method="GET" class="d-flex gap-2">
                        <div class="caja-blanca px-3 py-1 d-flex flex-column justify-content-center flex-grow-1" style="height: 50px;">
                            <small class="texto-terracota fw-bold d-block" style="font-size: 0.65rem; line-height: 1;">PIDIENDO DESDE</small>
                            <select name="idSucursal" class="form-select border-0 shadow-none p-0 fw-bold bg-transparent" style="font-size: 0.9rem;">
                                <c:choose>
                                    <c:when test="${not empty listaSucursales and not empty listaSucursales.iterator}">
                                        <c:forEach var="suc" items="${listaSucursales.iterator}">
                                            <option value="${suc.id}" ${suc.id == idSucursalSeleccionada ? 'selected' : ''}>
                                                Papito's ${suc.municipio} - ${suc.calle}
                                            </option>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <option value="1" ${idSucursalSeleccionada == 1 ? 'selected' : ''}>Papito's Centro</option>
                                        <option value="2" ${idSucursalSeleccionada == 2 ? 'selected' : ''}>Papito's Norte</option>
                                    </c:otherwise>
                                </c:choose>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-cafe rounded-4 px-4 fw-semibold" style="height: 50px;">
                            Ir
                        </button>
                    </form>
                </div>

            </div>

            <c:if test="${param.error == 'pedido'}">
                <div class="alert alert-danger rounded-4 mb-4" role="alert">
                    No se pudo registrar tu pedido. Verifica tu carrito e inténtalo de nuevo.
                </div>
            </c:if>

            <!-- Encabezado y botón de Historial de pedidos -->
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end gap-3">
                <div>
                    <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                        Buenos días, ${not empty sessionScope.usuarioLogueado ? sessionScope.usuarioLogueado.nombre : 'Invitado'} ${sessionScope.usuarioLogueado.apellidos}
                    </small>
                    <h1 class="fuente-titulo fw-bold display-5 mt-1 mb-2">
                        El mejor café <span class="fst-italic texto-terracota">para ti</span>
                    </h1>
                    <p class="text-muted mb-0">Recién preparado. Listo cuando tú lo estés.</p>
                </div>

                <div>
                    <c:choose>
                        <c:when test="${sessionScope.usuarioLogueado.rol == 'admin'}">
                            <a href="${pageContext.request.contextPath}/admin/productos"
                               class="btn btn-cafe rounded-pill px-4 py-2 shadow-sm fw-semibold">
                                + Agregar producto
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/PedidoServlet?action=historial"
                               class="btn btn-light rounded-pill px-4 py-2 shadow-sm fw-semibold"
                               style="color: #2B1E16; border: 1px solid rgba(43, 30, 22, 0.12);">
                                Historial de pedidos &rarr;
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Pestañas -->
            <div class="d-flex gap-3 border-bottom mt-4 mb-4">
                <button type="button" class="tab-btn active" onclick="cambiarTab(this, 'todos')">Todos</button>
                <button type="button" class="tab-btn" onclick="cambiarTab(this, 'cafe')">Café</button>
                <button type="button" class="tab-btn" onclick="cambiarTab(this, 'pan')">Panadería</button>
            </div>

            <div class="container px-0">
                <div class="row g-4">
                    <c:choose>
                        <c:when test="${not empty listp and not empty listp.iterator}">
                            <c:forEach var="p" items="${listp.iterator}">
                                <div class="col-12 col-md-6 col-lg-4 tarjeta-producto"
                                     data-categoria="${not empty p.categoria ? p.categoria.toLowerCase() : 'cafe'}">
                                    <div class="card h-100 border-0 rounded-4 shadow-sm overflow-hidden">
                                        <img src="${not empty p.img ? p.img : pageContext.request.contextPath.concat('/imgStaticas/icedCaramel.png')}"
                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/imgStaticas/icedCaramel.png';"
                                             class="card-img-top" alt="${p.nombre}" style="height: 200px; object-fit: cover;">
                                        <div class="card-body d-flex flex-column p-4">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <h5 class="card-title fw-bold mb-0" style="font-family: 'Playfair Display', serif; color: #3c2a21;">
                                                    <c:out value="${p.nombre}" />
                                                </h5>
                                                <span class="fw-bold fs-5" style="color: #c86d51;">
                                                    $${p.precio}
                                                </span>
                                            </div>
                                            <p class="card-text text-muted small flex-grow-1 mb-3">
                                                <c:out value="${p.desc}" />
                                            </p>
                                            <span class="badge rounded-pill align-self-start px-3 py-2 mb-3" style="background-color: #f5ebe0; color: #3c2a21;">
                                                    ${p.categoria}
                                            </span>
                                            <button type="button"
                                                    data-id="${p.id}"
                                                    data-nombre="<c:out value='${p.nombre}' />"
                                                    data-precio="${p.precio}"
                                                    onclick="agregarAlCarrito(this)"
                                                    class="btn btn-cafe w-100 rounded-3 py-2 fw-semibold">
                                                + Agregar a la orden
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <div class="col-12 text-center text-secondary fs-5 py-4">
                                No hay productos disponibles para esta búsqueda o sucursal.
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Lado derecho: Carrito -->
        <div class="col-lg-4 bg-white p-4 p-lg-5">
            <div class="sticky-top" style="top: 110px; z-index: 100;">
                <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                    Tu orden
                </small>
                <h3 class="fuente-titulo fw-bold mt-1 mb-3">
                    Carrito <span id="badgeCantidad" class="badge rounded-pill fs-6" style="background-color: #c86d51;">0</span>
                </h3>
                <div class="p-3 rounded-4 mb-3" style="background-color: #F4ECE4;">
                    <strong class="d-block mb-1" style="font-size: 0.9rem;">Evita la fila</strong>
                    <small class="text-muted">Recoge tu orden en tu sucursal más cercana en unos 10 minutos.</small>
                </div>

                <div id="listaCarrito" class="mb-3" style="max-height: 230px; overflow-y: auto;">
                    <p class="text-muted small text-center my-4">Tu carrito está vacío.</p>
                </div>

                <hr class="my-3" style="opacity: 0.12;">

                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted" style="font-size: 0.9rem;">Subtotal</span>
                    <span id="txtSubtotal" class="fw-semibold" style="font-size: 0.9rem;">$0.00</span>
                </div>

                <div class="d-flex justify-content-between align-items-center mt-3 mb-3 pt-2 border-top">
                    <span class="fw-bold fs-5">Total</span>
                    <span id="txtTotal" class="fw-bold fs-4 texto-terracota">$0.00</span>
                </div>

                <form action="${pageContext.request.contextPath}/PedidoServlet" method="POST">
                    <input type="hidden" name="itemsData" id="itemsData" value="">
                    <input type="hidden" name="totalPedido" id="totalPedido" value="0">
                    <input type="hidden" name="idSucursal" value="${not empty idSucursalSeleccionada ? idSucursalSeleccionada : 1}">

                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-muted mb-1">Método de pago</label>
                        <select name="metodoPago" class="form-select rounded-3">
                            <option value="Efectivo">Efectivo en sucursal</option>
                            <option value="Tarjeta">Tarjeta</option>
                        </select>
                    </div>

                    <button type="submit" id="btnConfirmar" disabled
                            class="btn w-100 rounded-4 py-3 px-4 fw-semibold d-flex justify-content-between align-items-center"
                            style="background-color: #3C2A21; color: #FAF8F5;">
                        <span id="txtBtnConfirmar">Confirmar pedido · $0.00</span>
                        <span>&rarr;</span>
                    </button>
                </form>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    let carrito = [];

    function cambiarTab(btn, categoria) {
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');

        document.querySelectorAll('.tarjeta-producto').forEach(card => {
            const cat = (card.getAttribute('data-categoria') || '')
                .normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
            card.style.display = (categoria === 'todos' || cat.includes(categoria)) ? 'block' : 'none';
        });
    }

    function agregarAlCarrito(btn) {
        const id = parseInt(btn.getAttribute('data-id'), 10);
        const nombre = btn.getAttribute('data-nombre');
        const precio = parseFloat(btn.getAttribute('data-precio'));

        const existente = carrito.find(item => item.id === id);
        if (existente) {
            existente.cantidad++;
        } else {
            carrito.push({ id: id, nombre: nombre, precio: precio, cantidad: 1 });
        }
        renderizarCarrito();
    }

    function quitarDelCarrito(id) {
        carrito = carrito.filter(item => item.id !== id);
        renderizarCarrito();
    }

    function renderizarCarrito() {
        const contenedor = document.getElementById('listaCarrito');
        let total = 0;
        let cantidadTotal = 0;
        let serializado = [];

        if (carrito.length === 0) {
            contenedor.innerHTML = '<p class="text-muted small text-center my-4">Tu carrito está vacío.</p>';
        } else {
            contenedor.innerHTML = carrito.map(item => {
                const sub = item.precio * item.cantidad;
                total += sub;
                cantidadTotal += item.cantidad;
                serializado.push(item.id + ':' + item.cantidad + ':' + item.precio.toFixed(2));

                return '<div class="d-flex justify-content-between align-items-center py-2 border-bottom">' +
                    '<div>' +
                    '<div class="fw-semibold small">' + item.cantidad + 'x ' + item.nombre + '</div>' +
                    '<small class="text-muted">$' + sub.toFixed(2) + '</small>' +
                    '</div>' +
                    '<button type="button" onclick="quitarDelCarrito(' + item.id + ')" ' +
                    'class="btn btn-sm text-danger fw-bold">&times;</button>' +
                    '</div>';
            }).join('');
        }

        document.getElementById('badgeCantidad').textContent = cantidadTotal;
        document.getElementById('txtSubtotal').textContent = '$' + total.toFixed(2);
        document.getElementById('txtTotal').textContent = '$' + total.toFixed(2);
        document.getElementById('txtBtnConfirmar').textContent = 'Confirmar pedido · $' + total.toFixed(2);
        document.getElementById('itemsData').value = serializado.join(';');
        document.getElementById('totalPedido').value = total.toFixed(2);
        document.getElementById('btnConfirmar').disabled = (carrito.length === 0);
    }
</script>
</body>
</html>