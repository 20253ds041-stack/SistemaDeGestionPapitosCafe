<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Agregar Empleado - Admin Papito's</title>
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
                <p class="mb-1 text-uppercase fw-semibold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                    GESTIÓN DE PERSONAL
                </p>
                <h1 class="fw-bold mb-2" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.2rem;">
                    Registrar empleado.
                </h1>
                <p class="text-muted mb-4" style="font-size: 0.95rem;">
                    Crea una cuenta operativa para baristas, cajeros o encargados de sucursal.
                </p>
                <c:if test="${not empty errorRegistro}">
                    <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
                        <div><b>⚠ ${errorRegistro}</b></div>
                    </div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin"  method="POST">
                    <input type="hidden" name="accion" value="registrar">
                    <!-- Nombres y Apellidos -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label for="txtNombres" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Nombres
                            </label>
                            <input type="text" id="txtNombres" name="txtNombres" required minlength="2"
                                   class="form-control rounded-4 p-3 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Ana Sofía">
                        </div>

                        <div class="col-md-6">
                            <label for="txtApellidos" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Apellidos
                            </label>
                            <input type="text" id="txtApellidos" name="txtApellidos" required minlength="2"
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
                               class="form-control rounded-4 p-3 shadow-none"
                               style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                               placeholder="empleado@papitoscafe.com">
                    </div>

                    <!-- Rol y Sucursal asignada -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label for="cmbRol" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Puesto / Rol
                            </label>
                            <select id="txtPuesto" name="txtPuesto" required
                                    class="form-select rounded-4 p-3 shadow-none"
                                    style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);">
                                <option value="" selected disabled>Selecciona un rol...</option>
                                <option value="empleado">Barista / Empleado</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label for="idSucursal" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Sucursal asignada
                            </label>
                            <select id="idSucursal" name="idSucursal" required
                                    class="form-select rounded-4 p-3 shadow-none"
                                    style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);">
                                <option value="" selected disabled>Selecciona sucursal...</option>
                                <c:forEach var="suc" items="${sucursales.iterator}">
                                    <option value="${suc.id}">${suc.municipio} ${suc.calle}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <!-- Contraseña temporal -->
                    <div class="mb-4">
                        <label for="txtPassword" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                            Contraseña inicial
                        </label>
                        <div class="position-relative">
                            <input type="password" id="txtPassword" name="txtPassword" required minlength="6"
                                   class="form-control rounded-4 p-3 pe-5 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Mínimo 6 caracteres">
                            <button type="button" onclick="togglePassword(this)"
                                    class="btn btn-sm position-absolute top-50 end-0 translate-middle-y me-2 rounded-3 fw-semibold px-3 py-1"
                                    style="background-color: #F3EAE0; color: #3C2A21; font-size: 0.8rem;">
                                Mostrar
                            </button>
                        </div>
                    </div>

                    <!-- Botones -->
                    <div class="d-flex flex-column flex-sm-row gap-3 pt-2">
                        <button type="submit" class="btn flex-grow-1 rounded-4 py-3 fw-semibold"
                                style="background-color: #3C2A21; color: #FAF8F5;">
                            Registrar empleado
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
<script>
    function togglePassword(btn) {
        const input = document.getElementById('txtPassword');
        if (input.type === 'password') {
            input.type = 'text';
            btn.textContent = 'Ocultar';
        } else {
            input.type = 'password';
            btn.textContent = 'Mostrar';
        }
    }
</script>
</body>
</html>
