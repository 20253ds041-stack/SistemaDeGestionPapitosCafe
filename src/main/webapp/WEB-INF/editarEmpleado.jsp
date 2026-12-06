<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 12/5/2026
  Time: 7:23 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Editar Empleado - Admin Papito's</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color: #FAF8F5;">
<!-- Barra superior -->
<div id="barraSuperior" class="sticky-top">
    <jsp:include page="../Plantillas/topBar.jsp" />
</div>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-12 col-md-9 col-lg-7">
            <div class="card border-0 rounded-4 shadow-sm p-4 p-md-5 bg-white">
                <div class="d-flex justify-content-between align-items-center mb-1">
                    <p class="mb-0 text-uppercase fw-semibold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                        GESTIÓN DE PERSONAL
                    </p>
                    <c:if test="${not empty empleado.codigoEmpleado}">
                        <span class="badge rounded-3 px-2.5 py-1.5 fw-semibold"
                              style="background-color: #2B1E16; color: #FAF8F5; letter-spacing: 0.04em;">
                                ${empleado.codigoEmpleado}
                        </span>
                    </c:if>
                </div>

                <h1 class="fw-bold mb-2" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.2rem;">
                    Editar empleado.
                </h1>
                <p class="text-muted mb-4" style="font-size: 0.95rem;">
                    Actualiza la información operativa, el correo o la sucursal asignada del barista.
                </p>

                <c:if test="${not empty errorEdicion}">
                    <div class="alert alert-danger rounded-4 border-0 mb-4" style="border-left: 4px solid #c0392b; background: #fdecea; color: #7f1d1d;">
                        <b>⚠ ${errorEdicion}</b>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/usuario" method="POST">
                    <input type="hidden" name="accion" value="actualizarEmpleado">
                    <input type="hidden" name="idUsuario" value="${empleado.id}">

                    <!-- Nombres y Apellidos -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label for="txtNombres" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Nombres
                            </label>
                            <input type="text" id="txtNombres" name="txtNombres" required minlength="2"
                                   value="${empleado.nombre}"
                                   class="form-control rounded-4 p-3 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Ana Sofía">
                        </div>

                        <div class="col-md-6">
                            <label for="txtApellidos" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Apellidos
                            </label>
                            <input type="text" id="txtApellidos" name="txtApellidos" required minlength="2"
                                   value="${empleado.apellido}"
                                   class="form-control rounded-4 p-3 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Ramírez Torres">
                        </div>
                    </div>

                    <!-- Correo institucional / acceso -->
                    <div class="mb-3">
                        <label for="txtEmail" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                            Correo electrónico de acceso
                        </label>
                        <input type="email" id="txtEmail" name="txtEmail" required
                               value="${empleado.correo}"
                               class="form-control rounded-4 p-3 shadow-none"
                               style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                               placeholder="empleado@papitoscafe.com">
                    </div>

                    <!-- Rol y Sucursal asignada -->
                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <label for="txtPuesto" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Puesto / Rol
                            </label>
                            <select id="txtPuesto" name="txtPuesto" required
                                    class="form-select rounded-4 p-3 shadow-none"
                                    style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);">
                                <option value="empleado" selected>Barista / Empleado</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label for="idSucursal" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Sucursal asignada
                            </label>
                            <select id="idSucursal" name="idSucursal" required
                                    class="form-select rounded-4 p-3 shadow-none"
                                    style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);">
                                <option value="" disabled>Selecciona sucursal...</option>
                                <c:forEach var="suc" items="${sucursales.iterator}">
                                    <option value="${suc.id}" ${suc.id == empleado.idSucursal ? 'selected' : ''}>
                                            ${suc.municipio} ${suc.calle}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <!-- Botones -->
                    <div class="d-flex flex-column flex-sm-row gap-3 pt-2">
                        <button type="submit" class="btn flex-grow-1 rounded-4 py-3 fw-semibold"
                                style="background-color: #3C2A21; color: #FAF8F5;">
                            Guardar cambios
                        </button>
                        <a href="${pageContext.request.contextPath}/admin?action=empleado" class="btn rounded-4 py-3 px-4 fw-semibold text-center"
                           style="background-color: #F3EAE0; color: #3C2A21;">
                            Cancelar
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
