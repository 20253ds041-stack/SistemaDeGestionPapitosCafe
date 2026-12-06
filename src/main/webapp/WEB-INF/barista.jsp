<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="mx.edu.utez.sistemagestiondepapitoscafe.model.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario" %>
<%@ page import="mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido" %>
<%@ page import="mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean" %>
<%
    ListaEnlazada<Pedido> listaPedidos = (ListaEnlazada<Pedido>) request.getAttribute("listaPedidos");
    ListaEnlazada<Inventario> listaInventario = (ListaEnlazada<Inventario>) request.getAttribute("listaInventario");
    Lista<ProductoBean> listaCatalogo = (Lista<ProductoBean>) request.getAttribute("listaCatalogo");
    Object idSucursalAttr = request.getAttribute("idSucursal");
    int idSucursalActual = (idSucursalAttr != null) ? Integer.parseInt(idSucursalAttr.toString()) : 1;

    int cntPendientes = 0, cntPreparacion = 0, cntListas = 0, cntCompletadas = 0;
    int totalOrdenes = 0;

    if (listaPedidos != null) {
        Nodo<Pedido> aux = listaPedidos.getCabeza();
        while (aux != null) {
            Pedido p = aux.getDato();
            totalOrdenes++;
            if ("PENDIENTE".equals(p.getEstado())) cntPendientes++;
            else if ("EN_PREPARACION".equals(p.getEstado())) cntPreparacion++;
            else if ("LISTA".equals(p.getEstado())) cntListas++;
            else if ("COMPLETADA".equals(p.getEstado())) cntCompletadas++;
            aux = aux.getSiguiente();
        }
    }

    int totalProductos = (listaInventario != null) ? listaInventario.tamano() : 0;
    int stockBajo = 0;
    if (listaInventario != null) {
        Nodo<Inventario> auxInv = listaInventario.getCabeza();
        while (auxInv != null) {
            if (auxInv.getDato().getCantidad() <= 5) stockBajo++;
            auxInv = auxInv.getSiguiente();
        }
    }

    int ordenesActivas = cntPendientes + cntPreparacion + cntListas;
    SimpleDateFormat formatoHora = new SimpleDateFormat("HH:mm");
%>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>The Papito's - Barista</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,600;1,700&display=swap" rel="stylesheet">

    <style>
        body { background-color: #FAF8F5; color: #2B1E16; }
        .fuente-titulo { font-family: 'Playfair Display', Georgia, serif; }
        .texto-terracota { color: #c86d51; }
        .caja-blanca { background: #fff; border: 1px solid rgba(43, 30, 22, 0.12); border-radius: 1rem; }
        .tab-btn {
            background: none; border: none; border-bottom: 2px solid transparent;
            color: #6c635b; font-weight: 500; padding: 0.65rem 1rem;
            display: inline-flex; align-items: center; gap: 0.5rem;
        }
        .tab-btn.active, .tab-btn:hover { color: #2B1E16; font-weight: 700; border-bottom-color: #9e583c; }
        .badge-tienda { background-color: #E7F2E8; color: #2E6B38; font-size: 0.8rem; font-weight: 600; }
        .punto-estado { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }
        .icono-kpi {
            width: 48px; height: 48px; border-radius: 0.85rem;
            background-color: #F7EAE6; color: #c86d51;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.25rem; flex-shrink: 0;
        }
        .columna-kanban {
            background-color: #F4EFE8; border: 1px solid rgba(43, 30, 22, 0.08);
            border-radius: 1.15rem; padding: 1rem; min-height: 460px;
        }
        .badge-tiempo {
            background-color: #FDF1D6; color: #9A6715;
            font-size: 0.75rem; font-weight: 600; padding: 0.25rem 0.6rem; border-radius: 0.5rem;
        }
        .btn-cafe { background-color: #3C2A21; color: #FAF8F5; border: none; }
        .btn-cafe:hover { background-color: #2B1E16; color: #FAF8F5; }
        .btn-detalles { background-color: #FAF8F5; color: #2B1E16; border: 1px solid rgba(43, 30, 22, 0.14); }
        .btn-detalles:hover { background-color: #F4ECE4; color: #2B1E16; }
    </style>
</head>
<body>
<div id="barraSuperior" class="sticky-top" style="z-index: 1020;">
    <jsp:include page="/Plantillas/topBar.jsp"/>
</div>

<div class="container-fluid px-4 px-lg-5 py-4 py-lg-5" style="max-width: 1480px;">

    <!-- Encabezado -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end gap-3 mb-4">
        <div>
            <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.15em; font-size: 0.75rem;">
                PANEL OPERATIVO
            </small>
            <h1 class="fuente-titulo fw-bold display-5 mt-1 mb-1">
                Buenos días, <span class="fst-italic texto-terracota">${sessionScope.usuarioLogueado.nombre} ${sessionScope.usuarioLogueado.apellidos}</span>
            </h1>
            <p class="text-muted mb-0">Esto es lo que está pasando en Papito's hoy.</p>
        </div>
        <div>
            <span class="badge-tienda rounded-pill px-3 py-2 d-inline-flex align-items-center gap-2">
                <span class="punto-estado" style="background-color: #3a7d44;"></span>
                Tienda abierta · En vivo
            </span>
        </div>
    </div>

    <!-- Pestañas -->
    <div class="d-flex gap-3 border-bottom mb-4">
        <button type="button" id="btnTabOrdenes" class="tab-btn active" onclick="cambiarTab(this, 'panelOrdenes')">
            <i class="bi bi-grid"></i>
            <span>Tablero de órdenes</span>
            <span class="badge rounded-pill" style="background-color: #c86d51; font-size: 0.72rem;"><%= ordenesActivas %></span>
        </button>
        <button type="button" id="btnTabInventario" class="tab-btn" onclick="cambiarTab(this, 'panelInventario')">
            <i class="bi bi-box-seam"></i>
            <span>Inventario</span>
        </button>
        <button type="button" id="btnTabCatalogo" class="tab-btn" onclick="cambiarTab(this, 'panelCatalogo')">
            <i class="bi bi-journal-plus"></i>
            <span>Catálogo</span>
        </button>
    </div>

    <!-- Vista: Tablero de órdenes -->
    <div id="panelOrdenes" class="seccion-tab">

        <!-- KPIs -->
        <div class="row g-3 mb-5">
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="caja-blanca p-3 p-lg-4 d-flex align-items-center gap-3 h-100">
                    <div class="icono-kpi"><i class="bi bi-cup-hot"></i></div>
                    <div>
                        <small class="text-muted fw-bold text-uppercase d-block" style="font-size: 0.68rem;">ÓRDENES HOY</small>
                        <div class="fw-bold fs-3 lh-sm my-1"><%= totalOrdenes %></div>
                        <small class="fw-semibold" style="color: #3a7d44; font-size: 0.75rem;"><%= ordenesActivas %> activas en cola</small>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="caja-blanca p-3 p-lg-4 d-flex align-items-center gap-3 h-100">
                    <div class="icono-kpi"><i class="bi bi-clock"></i></div>
                    <div>
                        <small class="text-muted fw-bold text-uppercase d-block" style="font-size: 0.68rem;">TIEMPO PROM. PREP.</small>
                        <div class="fw-bold fs-3 lh-sm my-1">6m 24s</div>
                        <small class="fw-semibold" style="color: #3a7d44; font-size: 0.75rem;">Ritmo óptimo</small>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="caja-blanca p-3 p-lg-4 d-flex align-items-center gap-3 h-100">
                    <div class="icono-kpi"><i class="bi bi-box-seam"></i></div>
                    <div>
                        <small class="text-muted fw-bold text-uppercase d-block" style="font-size: 0.68rem;">TOTAL PRODUCTOS</small>
                        <div class="fw-bold fs-3 lh-sm my-1"><%= totalProductos %></div>
                        <small class="text-muted" style="font-size: 0.75rem;">Activos en menú</small>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="caja-blanca p-3 p-lg-4 d-flex align-items-center gap-3 h-100">
                    <div class="icono-kpi"><i class="bi bi-bell"></i></div>
                    <div>
                        <small class="text-muted fw-bold text-uppercase d-block" style="font-size: 0.68rem;">STOCK BAJO</small>
                        <div class="fw-bold fs-3 lh-sm my-1"><%= stockBajo %></div>
                        <small class="texto-terracota fw-semibold" style="font-size: 0.75rem;">Con 5 o menos unidades</small>
                    </div>
                </div>
            </div>
        </div>

        <!-- Cola Kanban -->
        <div class="d-flex justify-content-between align-items-end mb-3">
            <div>
                <h2 class="fuente-titulo fw-bold h3 mb-1">Cola de órdenes en vivo</h2>
                <p class="text-muted small mb-0">Las órdenes avanzan de izquierda a derecha · Prioridad FIFO</p>
            </div>
        </div>

        <div class="row g-3">
            <!-- Columna 1: PENDIENTE -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="columna-kanban">
                    <div class="d-flex justify-content-between align-items-center mb-3 px-1">
                        <div class="d-flex align-items-center gap-2">
                            <span class="punto-estado" style="background-color: #9e583c;"></span>
                            <span class="fw-bold small">Pendientes / Nuevas</span>
                        </div>
                        <span class="caja-blanca px-2 py-1 small fw-bold" style="border-radius: 0.5rem; font-size: 0.75rem;"><%= cntPendientes %></span>
                    </div>
                    <%
                        if (listaPedidos != null) {
                            Nodo<Pedido> actual = listaPedidos.getCabeza();
                            while (actual != null) {
                                Pedido p = actual.getDato();
                                if ("PENDIENTE".equals(p.getEstado())) {
                    %>
                    <div class="caja-blanca p-3 mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fuente-titulo fw-bold fs-5">#<%= String.format("%04d", p.getId()) %></span>
                            <span class="badge-tiempo"><i class="bi bi-clock me-1"></i><%= p.getFecha() != null ? formatoHora.format(p.getFecha()) : "--:--" %></span>
                        </div>
                        <div class="fw-semibold" style="font-size: 0.95rem;"><%= p.getNombreCliente() %></div>
                        <div class="text-muted small mb-3"><%= p.getResumenProductos() %></div>
                        <div class="d-flex align-items-center gap-2 mb-3" style="font-size: 0.78rem; color: #3a7d44;">
                            <span class="punto-estado" style="background-color: #3a7d44;"></span>
                            <span class="fw-semibold">Pagado · <%= p.getPago() %></span>
                        </div>
                        <form action="BaristaServlet" method="POST">
                            <input type="hidden" name="accion" value="cambiarEstado">
                            <input type="hidden" name="idPedido" value="<%= p.getId() %>">
                            <input type="hidden" name="nuevoEstado" value="EN_PREPARACION">
                            <button type="submit" class="btn btn-cafe w-100 rounded-3 py-2 px-3 fw-semibold d-flex justify-content-between align-items-center" style="font-size: 0.85rem;">
                                <span>Comenzar preparación</span>
                                <span>&rsaquo;</span>
                            </button>
                        </form>
                    </div>
                    <%
                                }
                                actual = actual.getSiguiente();
                            }
                        }
                    %>
                </div>
            </div>

            <!-- Columna 2: EN_PREPARACION -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="columna-kanban">
                    <div class="d-flex justify-content-between align-items-center mb-3 px-1">
                        <div class="d-flex align-items-center gap-2">
                            <span class="punto-estado" style="background-color: #c86d51;"></span>
                            <span class="fw-bold small">En preparación</span>
                        </div>
                        <span class="caja-blanca px-2 py-1 small fw-bold" style="border-radius: 0.5rem; font-size: 0.75rem;"><%= cntPreparacion %></span>
                    </div>
                    <%
                        if (listaPedidos != null) {
                            Nodo<Pedido> actual = listaPedidos.getCabeza();
                            while (actual != null) {
                                Pedido p = actual.getDato();
                                if ("EN_PREPARACION".equals(p.getEstado())) {
                    %>
                    <div class="caja-blanca p-3 mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fuente-titulo fw-bold fs-5">#<%= String.format("%04d", p.getId()) %></span>
                            <span class="badge-tiempo"><i class="bi bi-clock me-1"></i><%= p.getFecha() != null ? formatoHora.format(p.getFecha()) : "--:--" %></span>
                        </div>
                        <div class="fw-semibold" style="font-size: 0.95rem;"><%= p.getNombreCliente() %></div>
                        <div class="text-muted small mb-3"><%= p.getResumenProductos() %></div>
                        <div class="d-flex align-items-center gap-2 mb-3" style="font-size: 0.78rem; color: #3a7d44;">
                            <span class="punto-estado" style="background-color: #3a7d44;"></span>
                            <span class="fw-semibold">Pagado · <%= p.getPago() %></span>
                        </div>
                        <form action="BaristaServlet" method="POST">
                            <input type="hidden" name="accion" value="cambiarEstado">
                            <input type="hidden" name="idPedido" value="<%= p.getId() %>">
                            <input type="hidden" name="nuevoEstado" value="LISTA">
                            <button type="submit" class="btn btn-cafe w-100 rounded-3 py-2 px-3 fw-semibold d-flex justify-content-between align-items-center" style="font-size: 0.85rem;">
                                <span>Marcar como lista</span>
                                <span>&rsaquo;</span>
                            </button>
                        </form>
                    </div>
                    <%
                                }
                                actual = actual.getSiguiente();
                            }
                        }
                    %>
                </div>
            </div>

            <!-- Columna 3: LISTA -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="columna-kanban">
                    <div class="d-flex justify-content-between align-items-center mb-3 px-1">
                        <div class="d-flex align-items-center gap-2">
                            <span class="punto-estado" style="background-color: #3a7d44;"></span>
                            <span class="fw-bold small">Listas para recoger</span>
                        </div>
                        <span class="caja-blanca px-2 py-1 small fw-bold" style="border-radius: 0.5rem; font-size: 0.75rem;"><%= cntListas %></span>
                    </div>
                    <%
                        if (listaPedidos != null) {
                            Nodo<Pedido> actual = listaPedidos.getCabeza();
                            while (actual != null) {
                                Pedido p = actual.getDato();
                                if ("LISTA".equals(p.getEstado())) {
                    %>
                    <div class="caja-blanca p-3 mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fuente-titulo fw-bold fs-5">#<%= String.format("%04d", p.getId()) %></span>
                            <span class="badge-tiempo"><i class="bi bi-clock me-1"></i><%= p.getFecha() != null ? formatoHora.format(p.getFecha()) : "--:--" %></span>
                        </div>
                        <div class="fw-semibold" style="font-size: 0.95rem;"><%= p.getNombreCliente() %></div>
                        <div class="text-muted small mb-3"><%= p.getResumenProductos() %></div>
                        <div class="d-flex align-items-center gap-2 mb-3" style="font-size: 0.78rem; color: #3a7d44;">
                            <span class="punto-estado" style="background-color: #3a7d44;"></span>
                            <span class="fw-semibold">Pagado · <%= p.getPago() %></span>
                        </div>
                        <form action="BaristaServlet" method="POST">
                            <input type="hidden" name="accion" value="cambiarEstado">
                            <input type="hidden" name="idPedido" value="<%= p.getId() %>">
                            <input type="hidden" name="nuevoEstado" value="COMPLETADA">
                            <button type="submit" class="btn btn-cafe w-100 rounded-3 py-2 px-3 fw-semibold d-flex justify-content-between align-items-center" style="font-size: 0.85rem;">
                                <span>Completar orden</span>
                                <span>&rsaquo;</span>
                            </button>
                        </form>
                    </div>
                    <%
                                }
                                actual = actual.getSiguiente();
                            }
                        }
                    %>
                </div>
            </div>

            <!-- Columna 4: COMPLETADA -->
            <div class="col-12 col-md-6 col-xl-3">
                <div class="columna-kanban">
                    <div class="d-flex justify-content-between align-items-center mb-3 px-1">
                        <div class="d-flex align-items-center gap-2">
                            <span class="punto-estado" style="background-color: #7c6f64;"></span>
                            <span class="fw-bold small">Completadas</span>
                        </div>
                        <span class="caja-blanca px-2 py-1 small fw-bold" style="border-radius: 0.5rem; font-size: 0.75rem;"><%= cntCompletadas %></span>
                    </div>
                    <%
                        if (listaPedidos != null) {
                            Nodo<Pedido> actual = listaPedidos.getCabeza();
                            while (actual != null) {
                                Pedido p = actual.getDato();
                                if ("COMPLETADA".equals(p.getEstado())) {
                    %>
                    <div class="caja-blanca p-3 mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="fuente-titulo fw-bold fs-5">#<%= String.format("%04d", p.getId()) %></span>
                            <span class="badge-tiempo"><i class="bi bi-clock me-1"></i><%= p.getFecha() != null ? formatoHora.format(p.getFecha()) : "--:--" %></span>
                        </div>
                        <div class="fw-semibold" style="font-size: 0.95rem;"><%= p.getNombreCliente() %></div>
                        <div class="text-muted small mb-3"><%= p.getResumenProductos() %></div>
                        <div class="d-flex align-items-center gap-2 mb-3" style="font-size: 0.78rem; color: #c86d51;">
                            <span class="punto-estado" style="background-color: #c86d51;"></span>
                            <span class="fw-semibold"><%= p.getPago() %> · $<%= String.format("%.2f", p.getTotal()) %></span>
                        </div>
                        <span class="btn btn-detalles w-100 rounded-3 py-2 px-3 fw-semibold text-center d-block" style="font-size: 0.85rem;">
                            Entregada
                        </span>
                    </div>
                    <%
                                }
                                actual = actual.getSiguiente();
                            }
                        }
                    %>
                </div>
            </div>
        </div>
    </div>

    <!-- Vista: Inventario -->
    <div id="panelInventario" class="seccion-tab d-none">
        <div class="caja-blanca p-4">
            <h3 class="fuente-titulo fw-bold mb-3">Inventario de sucursal</h3>
            <div class="table-responsive">
                <table class="table align-middle mb-0">
                    <thead>
                    <tr class="text-muted small text-uppercase">
                        <th>Producto</th>
                        <th>Categoría</th>
                        <th>Precio</th>
                        <th>Existencias</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (listaInventario != null) {
                            Nodo<Inventario> nodoInv = listaInventario.getCabeza();
                            while (nodoInv != null) {
                                Inventario inv = nodoInv.getDato();
                    %>
                    <tr>
                        <td class="fw-semibold"><%= inv.getNombreProducto() %></td>
                        <td class="text-capitalize text-muted"><%= inv.getCategoria() %></td>
                        <td>$<%= String.format("%.2f", inv.getPrecio()) %></td>
                        <td>
                            <span class="badge rounded-pill px-3 py-2 <%= inv.getCantidad() <= 5 ? "bg-danger-subtle text-danger" : "bg-success-subtle text-success" %>">
                                <%= inv.getCantidad() %> uds.
                            </span>
                        </td>
                    </tr>
                    <%
                                nodoInv = nodoInv.getSiguiente();
                            }
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Vista: Catálogo -->
    <div id="panelCatalogo" class="seccion-tab d-none">
        <div class="caja-blanca p-4">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div>
                    <h3 class="fuente-titulo fw-bold mb-1">Catálogo</h3>
                    <p class="text-muted small mb-0">Presiona <strong>+</strong> para agregar existencias a esta sucursal.</p>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table align-middle mb-0">
                    <thead>
                    <tr class="text-muted small text-uppercase">
                        <th>Producto</th>
                        <th>Categoría</th>
                        <th>Precio</th>
                        <th class="text-end">Existencias</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        if (listaCatalogo != null) {
                            for (ProductoBean prod : listaCatalogo) {
                    %>
                    <tr>
                        <td>
                            <div class="fw-semibold"><%= prod.getNombre() %></div>
                            <small class="text-muted"><%= prod.getDesc() != null ? prod.getDesc() : "" %></small>
                        </td>
                        <td class="text-capitalize text-muted"><%= prod.getCategoria() %></td>
                        <td class="fw-bold texto-terracota">$<%= String.format("%.2f", prod.getPrecio()) %></td>
                        <td class="text-end">
                            <button type="button"
                                    class="btn btn-cafe btn-sm rounded-3 px-3 py-1 fw-bold"
                                    data-id="<%= prod.getId() %>"
                                    data-nombre="<%= prod.getNombre() %>"
                                    onclick="abrirModalCantidad(this)">
                                +
                            </button>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<!-- Modal: Agregar Cantidad -->
<div class="modal fade" id="modalCantidad" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content rounded-4 border-0 shadow">
            <form action="BaristaServlet" method="POST">
                <input type="hidden" name="accion" value="agregarStock">
                <input type="hidden" name="idCatalogo" id="modalIdCatalogo" value="">
                <input type="hidden" name="idSucursal" value="<%= idSucursalActual %>">

                <div class="modal-body text-center p-4">
                    <small class="texto-terracota fw-bold text-uppercase" style="letter-spacing: 0.1em;">
                        Agregar al inventario
                    </small>
                    <h5 id="modalNombreProducto" class="fuente-titulo fw-bold mt-1 mb-3">Producto</h5>

                    <label for="inputCantidad" class="form-label fw-semibold small text-muted">Cantidad</label>
                    <input type="number" id="inputCantidad" name="cantidad" value="10" min="1" required
                           class="form-control form-control-lg text-center fw-bold rounded-3 mx-auto mb-4"
                           style="max-width: 130px;">

                    <div class="d-flex justify-content-center gap-2">
                        <button type="button" class="btn btn-detalles rounded-3 px-4 fw-semibold"
                                data-bs-dismiss="modal">
                            No
                        </button>
                        <button type="submit" class="btn btn-cafe rounded-3 px-4 fw-semibold">
                            Sí
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function cambiarTab(btn, idPanel) {
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        document.querySelectorAll('.seccion-tab').forEach(p => p.classList.add('d-none'));
        document.getElementById(idPanel).classList.remove('d-none');
    }

    function abrirModalCantidad(btn) {
        document.getElementById('modalIdCatalogo').value = btn.getAttribute('data-id');
        document.getElementById('modalNombreProducto').textContent = btn.getAttribute('data-nombre');
        document.getElementById('inputCantidad').value = 10;

        const modal = new bootstrap.Modal(document.getElementById('modalCantidad'));
        modal.show();
    }

    window.addEventListener('DOMContentLoaded', () => {
        const params = new URLSearchParams(window.location.search);
        if (params.get('tab') === 'catalogo') {
            cambiarTab(document.getElementById('btnTabCatalogo'), 'panelCatalogo');
        }
    });
</script>
</body>
</html>