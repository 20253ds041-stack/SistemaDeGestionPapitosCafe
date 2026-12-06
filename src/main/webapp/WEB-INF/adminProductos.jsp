<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>The Papito's - Administración de Catálogo</title>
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

        <!-- Lado izquierdo: Catálogo global -->
        <div class="col-lg-8 p-4 p-lg-5 border-end" style="background-color: #FAF8F5;">
            <div class="row g-3 align-items-center mb-5">

                <!-- Buscador + Botón Buscar (Búsqueda binaria) -->
                <div class="col-md-6">
                    <form action="${pageContext.request.contextPath}/admin/productos" method="GET" class="d-flex gap-2">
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
                    <form action="${pageContext.request.contextPath}/admin/productos" method="GET" class="d-flex gap-2">
                        <div class="caja-blanca px-3 py-1 d-flex flex-column justify-content-center flex-grow-1" style="height: 50px;">
                            <small class="texto-terracota fw-bold d-block" style="font-size: 0.65rem; line-height: 1;">SUCURSALES ACTIVAS</small>
                            <select name="idSucursal" class="form-select border-0 shadow-none p-0 fw-bold bg-transparent" style="font-size: 0.9rem;">
                                <c:forEach var="suc" items="${listaSucursales.iterator}">
                                    <option value="${suc.id}" ${suc.id == idSucursalSeleccionada ? 'selected' : ''}>
                                        Papito's ${suc.municipio} - ${suc.calle}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-cafe rounded-4 px-4 fw-semibold" style="height: 50px;">
                            Ir
                        </button>
                    </form>
                </div>
            </div>

            <c:if test="${param.exito == '1'}">
                <div class="alert alert-success rounded-4 mb-4">
                    Producto agregado al catálogo global. Ya está disponible para todas las sucursales.
                </div>
            </c:if>
            <c:if test="${param.error == '1'}">
                <div class="alert alert-danger rounded-4 mb-4">
                    Verifica que el nombre y el precio sean válidos.
                </div>
            </c:if>

            <!-- Encabezado Admin + Botón Clientes -->
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end gap-3">
                <div>
                    <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                        PANEL ADMINISTRADOR · ${sessionScope.usuarioLogueado.nombre} ${sessionScope.usuarioLogueado.apellidos}
                    </small>
                    <h1 class="fuente-titulo fw-bold display-5 mt-1 mb-2">
                        Catálogo <span class="fst-italic texto-terracota">general</span>
                    </h1>
                    <p class="text-muted mb-0">Los productos agregados aquí aparecen en todas las sucursales.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="${pageContext.request.contextPath}/BaristaServlet?idSucursal=${not empty idSucursalSeleccionada ? idSucursalSeleccionada : 1}"
                       class="btn btn-cafe rounded-pill px-4 py-2 shadow-sm fw-semibold">
                        Atender órdenes
                    </a>
                    <a href="${pageContext.request.contextPath}/usuario?action=listarClientes"
                       class="btn btn-light rounded-pill px-4 py-2 shadow-sm fw-semibold"
                       style="color: #2B1E16; border: 1px solid rgba(43, 30, 22, 0.12);">
                        Clientes +
                    </a>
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
                                No hay productos registrados en el catálogo.
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Lado derecho: Formulario para Agregar Producto -->
        <div class="col-lg-4 bg-white p-4 p-lg-5">
            <div class="sticky-top" style="top: 110px; z-index: 100;">
                <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em;">
                    Catálogo global
                </small>
                <h3 class="fuente-titulo fw-bold mt-1 mb-3">
                    Agregar producto
                </h3>
                <div class="p-3 rounded-4 mb-4" style="background-color: #F4ECE4;">
                    <strong class="d-block mb-1" style="font-size: 0.9rem;">Disponible en todas las sucursales</strong>
                    <small class="text-muted">Al guardarlo, cada sucursal podrá asignarle sus existencias.</small>
                </div>

                <form action="${pageContext.request.contextPath}/admin/productos" method="POST">
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Nombre del producto</label>
                        <input type="text" name="nombre" required class="form-control rounded-3"
                               placeholder="Ej. Flat White">
                    </div>

                    <div class="mb-3">
                        <label class="form-label small fw-bold">Características / Descripción</label>
                        <textarea name="descripcion" rows="3" required class="form-control rounded-3"
                                  placeholder="Ej. Espresso doble con microespuma sedosa..."></textarea>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-6">
                            <label class="form-label small fw-bold">Precio ($)</label>
                            <input type="number" step="0.01" min="1" name="precio" required class="form-control rounded-3"
                                   placeholder="55.00">
                        </div>
                        <div class="col-6">
                            <label class="form-label small fw-bold">Categoría</label>
                            <select name="categoria" class="form-select rounded-3">
                                <option value="Café">Café</option>
                                <option value="Panadería">Panadería</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label small fw-bold">URL de imagen (opcional)</label>
                        <input type="text" name="urlImagen" class="form-control rounded-3"
                               placeholder="imgStaticas/icedCaramel.png">
                    </div>

                    <button type="submit"
                            class="btn w-100 rounded-4 py-3 px-4 fw-semibold d-flex justify-content-between align-items-center"
                            style="background-color: #3C2A21; color: #FAF8F5;">
                        <span>+ Agregar producto</span>
                        <span>&rarr;</span>
                    </button>
                </form>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function cambiarTab(btn, categoria) {
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');

        document.querySelectorAll('.tarjeta-producto').forEach(card => {
            const cat = (card.getAttribute('data-categoria') || '')
                .normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
            card.style.display = (categoria === 'todos' || cat.includes(categoria)) ? 'block' : 'none';
        });
    }
</script>
</body>
</html>