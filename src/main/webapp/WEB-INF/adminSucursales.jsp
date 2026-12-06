<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestión de Sucursales | The Papito's Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            background-color: #FAF8F5;
            color: #2B1E16;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
        .titulo-serif {
            font-family: 'Playfair Display', serif;
            color: #2B1E16;
        }
        .btn-terracota {
            background-color: #c86d51;
            color: #FFFFFF;
            border: none;
            transition: all 0.2s ease;
        }
        .btn-terracota:hover {
            background-color: #b35c41;
            color: #FFFFFF;
        }
        .btn-outline-cafe {
            border: 1px solid rgba(43, 30, 22, 0.25);
            color: #2B1E16;
            background-color: #FAF8F5;
            transition: all 0.2s ease;
        }
        .btn-outline-cafe:hover {
            background-color: #2B1E16;
            color: #FAF8F5;
        }
        .card-papitos {
            background-color: #FFFFFF;
            border: 1px solid rgba(43, 30, 22, 0.1);
            border-radius: 1.25rem;
        }
        .tabla-papitos thead th {
            background-color: #FAF8F5;
            color: #2B1E16;
            font-weight: 600;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 1px solid rgba(43, 30, 22, 0.12);
            padding: 1rem 1.25rem;
        }
        .tabla-papitos tbody td {
            padding: 1rem 1.25rem;
            vertical-align: middle;
            border-bottom: 1px solid rgba(43, 30, 22, 0.06);
        }
        .btn-terracota {
            background-color: #c86d51 !important;
            color: #FFFFFF !important;
            border: none !important;
            transition: all 0.2s ease;
        }
        .btn-terracota:hover {
            background-color: #b35c41 !important;
            color: #FFFFFF !important;
        }
    </style>
</head>
<body>

<div id="barraSuperior" class="sticky-top">
    <jsp:include page="../Plantillas/topBar.jsp" />
</div>

<div class="container py-5">
    <!-- Encabezado y botones Regresar / Agregar arriba -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
        <div>
            <span style="color: #c86d51; font-weight: 600; font-size: 0.85rem; letter-spacing: 0.12em;">
                PUNTOS DE VENTA
            </span>
            <h1 class="titulo-serif mb-1">Sucursales</h1>
            <p class="text-muted mb-0" style="font-size: 0.95rem;">
                Consulta y actualiza las ubicaciones activas de The Papito's Cafe.
            </p>
        </div>

        <div class="d-flex flex-wrap align-items-center gap-2">
            <a href="${pageContext.request.contextPath}/admin?action=inicio"
               class="btn btn-outline-cafe rounded-4 px-4 py-3 fw-semibold d-inline-flex align-items-center gap-2">
                <i class="bi bi-arrow-left"></i>
                Regresar
            </a>

            <a href="${pageContext.request.contextPath}/admin?action=agregar"
               class="btn btn-terracota rounded-4 px-4 py-3 fw-semibold d-inline-flex align-items-center gap-2 shadow-sm">
                <i class="bi bi-plus-circle-fill"></i>
                Agregar sucursal
            </a>
        </div>
    </div>

    <!-- Alertas de retroalimentación -->
    <c:if test="${not empty aceptado}">
        <div class="alert alert-success rounded-4 border-0 shadow-sm mb-4" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${aceptado}
        </div>
    </c:if>

    <!-- Tabla de Sucursales -->
    <div class="card-papitos shadow-sm overflow-hidden">
        <div class="table-responsive">
            <table class="table tabla-papitos mb-0">
                <thead>
                <tr>
                    <th style="width: 100px;">ID</th>
                    <th>Municipio</th>
                    <th>Calle / Dirección</th>
                    <th class="text-end">Acciones</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="suc" items="${sucursales.iterator}">
                    <tr>
                        <td class="fw-semibold text-muted">#${suc.id}</td>
                        <td>
                            <div class="fw-semibold d-flex align-items-center gap-2" style="color: #2B1E16;">
                                <i class="bi bi-geo-alt-fill" style="color: #c86d51;"></i>
                                    ${suc.municipio}
                            </div>
                        </td>
                        <td>${suc.calle}</td>
                        <td class="text-end">
                            <a href="${pageContext.request.contextPath}/admin?action=editarSucursal&id=${suc.id}"
                               class="btn btn-outline-cafe btn-sm rounded-3 px-3 py-2 fw-medium d-inline-flex align-items-center gap-1">
                                <i class="bi bi-pencil-square"></i>
                                Editar
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty sucursales or sucursales.isEmpty()}">
                    <tr>
                        <td colspan="4" class="text-center py-5 text-muted">
                            <i class="bi bi-shop fs-1 d-block mb-2" style="color: #c86d51;"></i>
                            Aún no hay sucursales registradas. Haz clic en <strong>Agregar sucursal</strong> para crear la primera.
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>