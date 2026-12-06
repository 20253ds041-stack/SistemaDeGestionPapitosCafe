<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Crear cuenta - The Papito's Cafe</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<!-- Barra superior -->
<div id="barraSuperior" class="sticky-top">
    <jsp:include page="../Plantillas/topBar.jsp" />
</div>

<div class="container-fluid px-0">
    <div class="row g-0" style="min-height: calc(100vh - 117px);">
        <!-- Imagen / lado izquierdo -->
        <div class="col-lg-5 position-relative d-none d-lg-block">
            <img src="${pageContext.request.contextPath}/imgStaticas/icedMatcha.png" class="w-100 h-100 position-absolute top-0 start-0"
                 style="object-fit: cover; filter: brightness(0.70);" alt="Iced Matcha">
            <div class="position-absolute bottom-0 start-0 p-4 p-lg-5 text-white">
                <h1 class="fw-bold mb-0" style="font-family: 'Playfair Display', serif; font-size: 2.3rem; line-height: 1.2;">
                    Tu café favorito listo cuando desees.
                </h1>
            </div>
        </div>

        <!-- Formulario / lado derecho -->
        <div class="col-lg-7 d-flex flex-column justify-content-center align-items-center px-4 py-4" style="background-color: #FAF8F5;">
            <div class="w-100" style="max-width: 460px;">
                <p class="mb-1 text-uppercase fw-semibold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                    ÚNETE A THE PAPITO'S
                </p>
                <h1 class="fw-bold mb-4" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.35rem;">
                    Crear cuenta.
                </h1>
                <c:if test="${not empty errorRegistro}">
                    <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
                        <div><b>⚠ ${errorRegistro}</b></div>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/usuario"  method="POST">
                    <input type="hidden" name="accion" value="registrar">

                    <!-- Nombres y Apellidos en la misma fila -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label for="txtNombres" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Nombres
                            </label>
                            <input type="text" id="txtNombres" name="txtNombres" required minlength="2"
                                   class="form-control bg-white rounded-4 p-3 shadow-none"
                                   style="border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Juan Carlos">
                        </div>

                        <div class="col-md-6">
                            <label for="txtApellidos" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Apellidos
                            </label>
                            <input type="text" id="txtApellidos" name="txtApellidos" required minlength="2"
                                   class="form-control bg-white rounded-4 p-3 shadow-none"
                                   style="border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Pérez López">
                        </div>
                    </div>

                    <!-- Correo -->
                    <div class="mb-3">
                        <label for="txtEmail" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                            Correo electrónico
                        </label>
                        <input type="email" id="txtEmail" name="txtEmail" required
                               class="form-control bg-white rounded-4 p-3 shadow-none"
                               style="border: 1px solid rgba(43, 30, 22, 0.15);"
                               placeholder="tu@ejemplo.com">
                    </div>

                    <!-- Contraseña -->
                    <div class="mb-4">
                        <label for="txtPassword" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                            Contraseña
                        </label>
                        <div class="position-relative">
                            <input type="password" id="txtPassword" name="txtPassword" required minlength="6"
                                   class="form-control bg-white rounded-4 p-3 pe-5 shadow-none"
                                   style="border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Mínimo 6 caracteres">
                            <button type="button" onclick="togglePassword(this)"
                                    class="btn btn-sm position-absolute top-50 end-0 translate-middle-y me-2 rounded-3 fw-semibold px-3 py-1"
                                    style="background-color: #F3EAE0; color: #3C2A21; font-size: 0.8rem;">
                                Mostrar
                            </button>
                        </div>
                    </div>

                    <!-- Botón registrarse -->
                    <button type="submit" class="btn w-100 rounded-4 py-3 fw-semibold mb-3"
                            style="background-color: #3C2A21; color: #FAF8F5;">
                        Crear cuenta
                    </button>

                    <!-- Enlace a iniciar sesión -->
                    <div class="text-center">
                        <span style="color: #2B1E16; font-size: 0.9rem;">¿Ya tienes una cuenta? </span>
                        <a href="${pageContext.request.contextPath}/usuario?action=iniciar" class="fw-semibold text-decoration-none" style="color: #B86449; font-size: 0.9rem;">
                            Inicia sesión aquí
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
