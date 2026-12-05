<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestión de Empleados | The Papito's Cafe</title>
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
            background-color: #c86d51 !important;
            color: #FFFFFF !important;
            border: none !important;
            transition: all 0.2s ease;
        }
        .btn-terracota:hover {
            background-color: #b35c41 !important;
            color: #FFFFFF !important;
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
        .btn-outline-desactivar {
            border: 1px solid rgba(180, 58, 58, 0.35);
            color: #a63232;
            background-color: #fff8f8;
            transition: all 0.2s ease;
        }
        .btn-outline-desactivar:hover {
            background-color: #a63232;
            color: #FFFFFF;
        }
        .btn-outline-activar {
            border: 1px solid rgba(25, 135, 84, 0.35);
            color: #198754;
            background-color: #f4fbf7;
            transition: all 0.2s ease;
        }
        .btn-outline-activar:hover {
            background-color: #198754;
            color: #FFFFFF;
        }
        .card-papitos {
            background-color: #FFFFFF;
            border: 1px solid rgba(43, 30, 22, 0.1);
            border-radius: 1.25rem;
        }
        .input-busqueda {
            background-color: #FFFFFF;
            border: 1px solid rgba(43, 30, 22, 0.18);
            color: #2B1E16;
        }
        .input-busqueda:focus {
            border-color: #c86d51;
            box-shadow: 0 0 0 0.2rem rgba(200, 109, 81, 0.15);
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
                ADMINISTRACIÓN DE PERSONAL
            </span>
            <h1 class="titulo-serif mb-1">Empleados</h1>
            <p class="text-muted mb-0" style="font-size: 0.95rem;">
                Administra las cuentas del equipo de baristas y su sucursal asignada.
            </p>
        </div>

        <div class="d-flex flex-wrap align-items-center gap-2">
            <a href="${pageContext.request.contextPath}/admin?action=inicio"
               class="btn btn-outline-cafe rounded-4 px-4 py-3 fw-semibold d-inline-flex align-items-center gap-2">
                <i class="bi bi-arrow-left"></i>
                Regresar
            </a>

            <a href="${pageContext.request.contextPath}/admin?action=registrar"
               class="btn btn-terracota rounded-4 px-4 py-3 fw-semibold d-inline-flex align-items-center gap-2 shadow-sm">
                <i class="bi bi-person-plus-fill"></i>
                Agregar empleado
            </a>
        </div>
    </div>

    <!-- Barra de búsqueda por código, nombre o correo -->
    <form action="${pageContext.request.contextPath}/admin" method="get" class="mb-4">
        <input type="hidden" name="action" value="empleado">
        <div class="row g-2 align-items-center">
            <div class="col-md-6 col-lg-5">
                <div class="input-group">
                    <span class="input-group-text bg-white border-end-0 rounded-start-4"
                          style="border-color: rgba(43, 30, 22, 0.18);">
                        <i class="bi bi-search" style="color: #c86d51;"></i>
                    </span>
                    <input type="text" name="q" value="${param.q}"
                           class="form-control border-start-0 rounded-end-4 py-2.5 input-busqueda"
                           placeholder="Buscar por código, nombre o correo...">
                </div>
            </div>
            <div class="col-auto d-flex gap-2">
                <button type="submit" class="btn btn-terracota rounded-4 px-4 py-2 fw-semibold">
                    Buscar
                </button>
                <c:if test="${not empty param.q}">
                    <a href="${pageContext.request.contextPath}/admin?action=empleado"
                       class="btn btn-outline-cafe rounded-4 px-3 py-2 fw-medium">
                        Limpiar
                    </a>
                </c:if>
            </div>
        </div>
    </form>

    <!-- Alertas de retroalimentación -->
    <c:if test="${not empty mensajeExito}">
        <div class="alert alert-success rounded-4 border-0 shadow-sm mb-4" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${mensajeExito}
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger rounded-4 border-0 shadow-sm mb-4" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
        </div>
    </c:if>

    <!-- Tabla de Empleados -->
    <div class="card-papitos shadow-sm overflow-hidden">
        <div class="table-responsive">
            <table class="table tabla-papitos mb-0">
                <thead>
                <tr>
                    <th>Código</th>
                    <th>Nombre completo</th>
                    <th>Correo electrónico</th>
                    <th>Sucursal asignada</th>
                    <th>Estado</th>
                    <th class="text-end">Acciones</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="emp" items="${empleados.iterator}">
                    <tr class="${emp.estado==0 ? 'opacity-75' : ''}">
                        <td>
                            <span class="badge rounded-3 px-2.5 py-2 fw-semibold"
                                  style="background-color: #2B1E16; color: #FAF8F5; letter-spacing: 0.04em;">
                                    ${emp.codigoEmpleado}
                            </span>
                        </td>
                        <td>
                            <div class="fw-semibold" style="color: #2B1E16;">
                                    ${emp.nombre} ${emp.apellido}
                            </div>
                        </td>
                        <td>${emp.correo}</td>
                        <td>
                            <span class="badge rounded-pill px-3 py-2 fw-normal"
                                  style="background-color: #FAF8F5; color: #2B1E16; border: 1px solid rgba(43,30,22,0.15);">
                                <i class="bi bi-shop me-1" style="color: #c86d51;"></i>
                                ${emp.sucursalAsignada}
                            </span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${emp.estado == 1}">
                                    <span class="badge rounded-pill bg-success-subtle text-success px-3 py-2">Activo</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-secondary-subtle text-secondary px-3 py-2">Inactivo</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-end">
                            <div class="d-inline-flex align-items-center justify-content-end gap-2">
                                <!-- Botón Editar -->
                                <a href="${pageContext.request.contextPath}/usuario?action=editarEmpleado&id=${emp.id}"
                                   class="btn btn-outline-cafe btn-sm rounded-3 px-3 py-2 fw-medium d-inline-flex align-items-center gap-1">
                                    <i class="bi bi-pencil-square"></i>
                                    Editar
                                </a>

                                <!-- Formulario POST para Desactivar / Activar -->
                                <form action="${pageContext.request.contextPath}/usuario" method="post" class="m-0">
                                    <input type="hidden" name="accion" value="cambiarEstado">
                                    <input type="hidden" name="idUsuario" value="${emp.id}">
                                    <input type="hidden" name="nuevoEstado" value="${emp.estado == 1 ? 0 : 1}">

                                    <c:choose>
                                        <c:when test="${emp.estado == 1}">
                                            <button type="submit"
                                                    class="btn btn-outline-desactivar btn-sm rounded-3 px-3 py-2 fw-medium d-inline-flex align-items-center gap-1"
                                                    onclick="return confirm('¿Seguro que deseas desactivar a ${emp.nombre}? Ya no podrá iniciar sesión.');">
                                                <i class="bi bi-person-slash"></i>
                                                Desactivar
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="submit"
                                                    class="btn btn-outline-activar btn-sm rounded-3 px-3 py-2 fw-medium d-inline-flex align-items-center gap-1">
                                                <i class="bi bi-person-check"></i>
                                                Activar
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty empleados or empleados.isEmpty()}">
                    <tr>
                        <td colspan="6" class="text-center py-5 text-muted">
                            <i class="bi bi-people fs-1 d-block mb-2" style="color: #c86d51;"></i>
                            <c:choose>
                                <c:when test="${not empty param.q}">
                                    No se encontraron empleados que coincidan con "<strong>${param.q}</strong>".
                                </c:when>
                                <c:otherwise>
                                    Aún no hay empleados registrados. Haz clic en <strong>Agregar empleado</strong> para comenzar.
                                </c:otherwise>
                            </c:choose>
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