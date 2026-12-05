<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Agregar Sucursal - Admin Papito's</title>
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
                    PANEL DE ADMINISTRACIÓN
                </p>
                <h1 class="fw-bold mb-2" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-size: 2.2rem;">
                    Nueva sucursal.
                </h1>
                <p class="text-muted mb-4" style="font-size: 0.95rem;">
                    Registra una nueva ubicación de The Papito's Cafe para recibir pedidos.
                </p>

                <form action="${pageContext.request.contextPath}/admin"  method="POST">
                    <input type="hidden" name="accion" value="registrar">

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label for="txtEstado" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Estado
                            </label>
                            <input type="text" id="txtEstado" name="txtEstado" required
                                   value="${sucursal.estado}"
                                   class="form-control rounded-4 p-3 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Morelos">
                        </div>

                        <div class="col-md-6">
                            <label for="txtMunicipio" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                                Municipio
                            </label>
                            <input type="text" id="txtMunicipio" name="txtMunicipio" required
                                   value="${sucursal.municipio}"
                                   class="form-control rounded-4 p-3 shadow-none"
                                   style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                                   placeholder="Ej. Cuernavaca">
                        </div>
                    </div>

                    <!-- Calle y número -->
                    <div class="mb-4">
                        <label for="txtCalle" class="form-label fw-semibold mb-2" style="color: #2B1E16; font-size: 0.9rem;">
                            Calle y número
                        </label>
                        <input type="text" id="txtCalle" name="txtCalle" required
                               value="${sucursal.calle}"
                               class="form-control rounded-4 p-3 shadow-none"
                               style="background-color: #FAF8F5; border: 1px solid rgba(43, 30, 22, 0.15);"
                               placeholder="Ej. Av. Central 124">
                    </div>

                    <!-- Botones de acción -->
                    <div class="d-flex flex-column flex-sm-row gap-3 pt-2">
                        <button type="submit" class="btn flex-grow-1 rounded-4 py-3 fw-semibold"
                                style="background-color: #3C2A21; color: #FAF8F5;">
                            Guardar sucursal
                        </button>
                        <a href="${pageContext.request.contextPath}/admin?action=sucursal" class="btn rounded-4 py-3 px-4 fw-semibold text-center"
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