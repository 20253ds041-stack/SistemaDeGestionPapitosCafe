<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 11/14/2026
  Time: 6:14 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bootstrap demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <!--Barra superior -->
    <div id="barraSuperior" class="sticky-top">
        <jsp:include page="../Plantillas/topBar.jsp" />
    </div>
    <div class="container-fluid px-0 overflow-hidden">
        <div class="row g-0" style="height: calc(100vh - 117px);">
            <!-- imagen /lado izq -->
            <div class="col-lg-5 position-relative h-100">
                <img src="${pageContext.request.contextPath}/imgStaticas/icedMatcha.png" class="w-100 h-100" style="object-fit: cover; filter: brightness(0.70);" alt="Iced Matcha">
                <div class="position-absolute bottom-0 start-0 p-4 p-lg-5 text-white">
                    <h1 class="fw-bold mb-0" style="font-family: 'Playfair Display', serif; font-size: 2.3rem; line-height: 1.2;">
                        Tu café favorito listo cuando desees.
                    </h1>
                </div>
            </div>

            <!-- Formulario / lado dercho-->
            <div class="col-lg-7 d-flex flex-column align-items-center px-4 h-100" style="background-color: #FAF8F5;">
                <div class="w-100 mt-5 pt-3" style="max-width: 440px;">
                    <p class="mb-1 text-uppercase fw-semibold" style="color: #B86449; letter-spacing: 0.15em; font-size: 0.75rem;">
                        BIENVENIDO A THE PAPITO'S
                    </p>
                    <h1 class="fw-bold mb-4" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.35rem;">
                        Iniciar sesión.
                    </h1>
                    <c:if test="${not empty mensajeExito}">
                        <div class="alert alert-success rounded-4 border-0 shadow-sm mb-4" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i>${mensajeExito}
                        </div>
                    </c:if>
                    <c:if test="${not empty errorLogin}">
                        <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
                            <div><b>⚠ ${errorLogin}</b></div>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/usuario"  method="POST">
                        <input type="hidden" name="accion" value="login">
                        <!-- correo -->
                        <div class="mb-3">
                            <label for="txtEmail" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Correo electrónico
                            </label>
                            <input type="email" id="txtEmail" name="txtEmail" required minlength="2"
                                   class="form-control bg-white rounded-4 p-3 shadow-none"
                                   style="border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="tu@ejemplo.com">
                        </div>

                        <!-- contrasena -->
                        <div class="mb-4">
                            <label for="txtPassword" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Contraseña
                            </label>
                            <div class="position-relative">
                                <input type="password" id="txtPassword" name="txtPassword" required
                                       class="form-control bg-white rounded-4 p-3 pe-5 shadow-none"
                                       style="border: 1px solid rgba(43, 30, 22, 0.15);"
                                       placeholder="Ingresa tu contraseña">
                                <button type="button" onclick="togglePassword()"
                                        class="btn btn-sm position-absolute top-50 end-0 translate-middle-y me-2 rounded-3 fw-semibold px-3 py-1"
                                        style="background-color: #F3EAE0; color: #3C2A21; font-size: 0.8rem;">
                                    Mostrar
                                </button>
                            </div>
                        </div>

                        <!-- Boton iniciar -->
                        <button type="submit" class="btn w-100 rounded-4 py-3 fw-semibold"
                                style="background-color: #3C2A21; color: #FAF8F5;">
                            Iniciar sesión
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </div>
</body>
</html>
<script>
    function togglePassword() {
        const input = document.getElementById('txtPassword');
        const btn = event.currentTarget;
        if (input.type === 'password') {
            input.type = 'text';
            btn.textContent = 'Ocultar';
        } else {
            input.type = 'password';
            btn.textContent = 'Mostrar';
        }
    }
</script>