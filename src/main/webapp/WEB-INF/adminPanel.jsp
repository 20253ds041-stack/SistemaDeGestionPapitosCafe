<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Panel de Administración - The Papito's Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #FAF8F5;
            color: #2B1E16;
        }
        .fuente-titulo {
            font-family: 'Playfair Display', Georgia, serif;
        }
        .texto-terracota {
            color: #c86d51;
        }
        .card-admin {
            background-color: #FFFFFF;
            border: 1px solid rgba(43, 30, 22, 0.10);
            border-radius: 1.25rem;
            transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
        }
        .card-admin:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 24px rgba(43, 30, 22, 0.08);
            border-color: #c86d51;
        }
        .icono-caja {
            width: 54px;
            height: 54px;
            background-color: #F4ECE4;
            color: #3C2A21;
            border-radius: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .btn-cafe {
            background-color: #3C2A21;
            color: #FAF8F5;
            transition: background-color 0.2s ease;
        }
        .btn-cafe:hover {
            background-color: #2B1E16;
            color: #FAF8F5;
        }
        .btn-crema {
            background-color: #F3EAE0;
            color: #3C2A21;
            transition: background-color 0.2s ease;
        }
        .btn-crema:hover {
            background-color: #e6d8c9;
            color: #2B1E16;
        }
    </style>
</head>
<body>
<!-- Barra superior -->
<div id="barraSuperior" class="sticky-top" style="z-index: 1020;">
    <jsp:include page="../Plantillas/topBar.jsp" />
</div>

<div class="container py-5" style="max-width: 1050px;">
    <!-- Encabezado de bienvenida -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end mb-5 pb-2 border-bottom" style="border-color: rgba(43, 30, 22, 0.1) !important;">
        <div>
            <p class="mb-1 text-uppercase fw-bold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                PANEL DE ADMINISTRACIÓN
            </p>
            <h1 class="fuente-titulo fw-bold display-5 mb-1">
                Bienvenido, <span class="fst-italic texto-terracota">${sessionScope.usuarioLogueado.nombre} ${sessionScope.usuarioLogueado.apellidos}</span>
            </h1>
            <p class="text-muted mb-0">
                Gestiona las sucursales, el equipo de trabajo y la operación de The Papito's Cafe.
            </p>
        </div>

        <div class="mt-3 mt-md-0">
            <a href="${pageContext.request.contextPath}/productos?action=todo"
               class="btn btn-crema rounded-4 px-4 py-2 fw-semibold" style="font-size: 0.9rem;">
                Ver catálogo público
            </a>
        </div>
    </div>

    <!-- Tarjetas principales de gestión -->
    <div class="row g-4 mb-5">
        <!-- Módulo 1: Sucursales -->
        <div class="col-md-6">
            <div class="card card-admin h-100 p-4 p-lg-5 shadow-sm">
                <div class="d-flex justify-content-between align-items-start mb-4">
                    <div class="icono-caja">
                        <!-- Icono SVG Sucursal / Tienda -->
                        <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M2.97 1.35A1 1 0 0 1 3.73 1h8.54a1 1 0 0 1 .76.35l2.609 3.044A1.5 1.5 0 0 1 16 5.37v.255a2.375 2.375 0 0 1-4.25 1.458A2.37 2.37 0 0 1 9.875 8 2.37 2.37 0 0 1 8 7.083 2.37 2.37 0 0 1 6.125 8a2.37 2.37 0 0 1-1.875-.917A2.375 2.375 0 0 1 0 5.625V5.37a1.5 1.5 0 0 1 .361-.976zm1.78 4.275a1.375 1.375 0 0 0 2.75 0 .5.5 0 0 1 1 0 1.375 1.375 0 0 0 2.75 0 .5.5 0 0 1 1 0 1.375 1.375 0 1 0 2.75 0V5.37a.5.5 0 0 0-.12-.325L12.27 2H3.73L1.12 5.045A.5.5 0 0 0 1 5.37v.255a1.375 1.375 0 0 0 2.75 0 .5.5 0 0 1 1 0M1.5 8.5A.5.5 0 0 1 2 9v6h1v-5a1 1 0 0 1 1-1h3a1 1 0 0 1 1 1v5h6V9a.5.5 0 0 1 1 0v6h.5a.5.5 0 0 1 0 1H.5a.5.5 0 0 1 0-1H1V9a.5.5 0 0 1 .5-.5M4 15h3v-5H4zm5-5a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1h-2a1 1 0 0 1-1-1zm3 0h-2v3h2z"/>
                        </svg>
                    </div>
                    <span class="badge rounded-pill px-3 py-2 fw-semibold" style="background-color: #F7EAE6; color: #B86449;">
                            Ubicaciones
                        </span>
                </div>

                <h3 class="fuente-titulo fw-bold mb-2">Gestión de Sucursales</h3>
                <p class="text-muted flex-grow-1 mb-4" style="font-size: 0.95rem; line-height: 1.6;">
                    Da de alta nuevas cafeterías, configura sus horarios de atención, teléfonos y direcciones para recibir pedidos en línea.
                </p>

                <div class="d-flex flex-column flex-sm-row gap-2">
                    <a href="agregarSucursal.jsp"
                       class="btn btn-cafe flex-grow-1 rounded-4 py-3 px-4 fw-semibold d-flex justify-content-between align-items-center">
                        <span>Agregar sucursal</span>
                        <span>&rarr;</span>
                    </a>
                </div>
            </div>
        </div>

        <!-- Módulo 2: Empleados -->
        <div class="col-md-6">
            <div class="card card-admin h-100 p-4 p-lg-5 shadow-sm">
                <div class="d-flex justify-content-between align-items-start mb-4">
                    <div class="icono-caja">
                        <!-- Icono SVG Personal / Empleados -->
                        <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M15 14s1 0 1-1-1-4-5-4-5 3-5 4 1 1 1 1zm-7.978-1L7 12.996c.001-.264.167-1.03.76-1.72C8.312 10.629 9.282 10 11 10c1.717 0 2.687.63 3.24 1.276.593.69.758 1.457.76 1.72l-.008.002-.014.002zM11 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4m3-2a3 3 0 1 1-6 0 3 3 0 0 1 6 0M6.936 9.28a6 6 0 0 0-1.23-.247A7 7 0 0 0 5 9c-4 0-5 3-5 4q0 1 1 1h4.216A2.24 2.24 0 0 1 5 13c0-1.01.377-2.042 1.09-2.904.243-.294.526-.569.846-.816M4.92 10A5.5 5.5 0 0 0 4 13H1c0-.26.164-1.03.76-1.724.545-.636 1.492-1.256 3.16-1.275ZM1.5 5.5a3 3 0 1 1 6 0 3 3 0 0 1-6 0m3-2a2 2 0 1 0 0 4 2 2 0 0 0 0-4"/>
                        </svg>
                    </div>
                    <span class="badge rounded-pill px-3 py-2 fw-semibold" style="background-color: #F7EAE6; color: #B86449;">
                            Personal
                        </span>
                </div>

                <h3 class="fuente-titulo fw-bold mb-2">Gestión de Empleados</h3>
                <p class="text-muted flex-grow-1 mb-4" style="font-size: 0.95rem; line-height: 1.6;">
                    Registra baristas, cajeros o administradores, asígnales su sucursal de trabajo y genera sus credenciales de acceso.
                </p>

                <div class="d-flex flex-column flex-sm-row gap-2">
                    <!-- Si cargas sucursales desde un Servlet antes de abrir la vista, cambia href a: ${pageContext.request.contextPath}/usuarios?action=nuevoEmpleado -->
                    <a href="${pageContext.request.contextPath}/usuario?action=empleado"
                       class="btn btn-cafe flex-grow-1 rounded-4 py-3 px-4 fw-semibold d-flex justify-content-between align-items-center">
                        <span>Agregar empleado</span>
                        <span>&rarr;</span>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Accesos rápidos inferiores -->
    <div class="p-4 rounded-4 bg-white border" style="border-color: rgba(43, 30, 22, 0.10) !important;">
        <div class="row align-items-center g-3">
            <div class="col-md-8">
                <small class="texto-terracota fw-bold text-uppercase d-block" style="letter-spacing: 0.12em; font-size: 0.7rem;">
                    OPERACIÓN DIARIA
                </small>
                <h5 class="fuente-titulo fw-bold mb-1">¿Necesitas revisar la cola de pedidos o el menú?</h5>
                <p class="text-muted small mb-0">
                    Accede rápidamente al historial general de órdenes o revisa la disponibilidad de productos.
                </p>
            </div>
            <div class="col-md-4 d-flex justify-content-md-end gap-2">
                <a href="historialPedidos.jsp" class="btn btn-crema rounded-4 px-4 py-2 fw-semibold" style="font-size: 0.9rem;">
                    Ver pedidos
                </a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>