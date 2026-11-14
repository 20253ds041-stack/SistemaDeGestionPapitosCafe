<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bootstrap demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <!--Barra superior-->
    <nav class="navbar navbar-expand-lg sticky-top py-1" style="background-color: #FAF8F5">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-3 py-0 my-0" href="index.jsp">
                <img src="imgStaticas/papitosLogos.png" alt="Logo The Papito's" style="width: 100px; height: 100px; object-fit: contain;">
                <div class="d-flex flex-column">
                    <h3 class="mb-0" style="color: #2B1E16; font-family: 'Playfair Display', serif; font-weight: 700; line-height: 1.1;">
                        The Papito's
                    </h3>
                    <span style="color: #c86d51; font-weight: 500; letter-spacing: 0.15em; line-height: 1.2;">
                        CAFE
                    </span>
                </div>
            </a>
        </div>
    </nav>
    <!--Cuerpo de la pagina -->
    <div class="container-fluid px-0">
        <div class="row g-0" style="min-height: 600px;">
            <!--Lado izq -->
            <div class="col-lg-6 d-flex flex-column justify-content-center align-items-start p-5 ps-lg-5" style="background-color: #3c2a21;">
                <div class="py-4 ps-lg-5 ms-lg-3">
                    <h5 class="text-uppercase mb-3" style="color: #EBBBA1; font-family: 'Playfair Display', serif; letter-spacing: 0.15em; font-size: 0.85rem;">
                        Bienvenido a Papito's
                    </h5>
                    <h1 class="display-4 fw-bold mb-4" style="color: #f5ebe0; font-family: 'Playfair Display', serif; line-height: 1.1;">
                        Buen cafe <br>
                        <span class="fst-italic" style="color: #EBBBA1;">Cero espera.</span>
                    </h1>
                    <p class="mb-4 pb-2" style="color: #f5ebe0; font-family: system-ui, -apple-system, sans-serif; font-size: 1.05rem; line-height: 1.65; max-width: 430px;">
                        Mira nuestro menú. ¿Te gustaría pedir algo? ¡Crea una cuenta y haz tu pedido desde aquí!
                    </p>
                    <div class="mb-4">
                        <a href="" class="btn rounded-4 d-inline-flex align-items-center gap-4 px-4 py-3 fw-semibold" style="background-color: #f5ebe0; color: #3c2a21; font-family: system-ui, -apple-system, sans-serif;">
                            <span>Crear cuenta</span>
                            <span>&rarr;</span>
                        </a>
                    </div>
                    <a href="" class="text-decoration-none pb-1" style="color: #f5ebe0; font-family: system-ui, -apple-system, sans-serif; font-size: 0.9rem; border-bottom: 1px solid rgba(245, 235, 224, 0.4);">
                        Ya tienes cuenta? inicia aqui
                    </a>
                </div>
            </div>

            <!--Lado drcho-->
            <div class="col-lg-6 position-relative" style="min-height: 500px;">
                <img class="w-100 h-100 position-absolute top-0 start-0" src="imgStaticas/croassantLate.png" style="object-fit: cover;">
                <!-- Difuminado-->
                <div class="position-absolute top-0 start-0 w-100 h-100"
                     style="background: linear-gradient(to right, #3c2a21 0%, transparent 25%);">
                </div>
                <!--Tarjeta de calificacion-->
                <div class="rounded-4 bg-white position-absolute bottom-0 start-0 ms-4 ms-lg-5 mb-4 mb-lg-5 px-4 py-3 z-1 shadow-sm">
                    <div class="d-flex align-items-center gap-3">
                        <h3 class="mb-0 fw-bold" style="font-family: 'Playfair Display', serif; color: #3c2a21;">4.6</h3>
                        <div>
                            <div style="color: #c86d51; font-size: 0.85rem; letter-spacing: 0.1em;">★★★★★</div>
                            <p class="mb-0 text-muted" style="font-size: 0.85rem;">Croassaint y Capuccino late</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="container-fluid py-5" style="background-color: #fff3df">
        <div class="text-center" >
            <h2 style="align-content: center;font-family: 'Playfair Display', serif; font-weight: 700;">Explora nuestro menu</h2>
        </div>
        <div class="d-flex justify-content-center flex-wrap gap-2 my-4">
            <a href="" class="btn rounded-pill px-4 btn-filtro-cafe active">Todo</a>
            <a href="" class="btn rounded-pill px-4 btn-filtro-cafe">Café</a>
            <a href="" class="btn rounded-pill px-4 btn-filtro-cafe">Panadería</a>
        </div>
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-6">
                    <!--Card de producto // este se repetira dependiendo de la cantidad de products q haya :v-->
                    <div class="card border-0 rounded-4 overflow-hidden shadow-sm h-100">
                        <!-- Contenedor de imagen + estado -->
                        <div class="position-relative">
                            <img src="imgStaticas/icedCaramel.png" class="w-100" style="height: 280px; object-fit: cover;" alt="Iced Caramel">

                            <!--Estado del producto-->
                            <div class="rounded-pill position-absolute top-0 start-0 m-3 px-3 py-1 shadow-sm d-inline-flex align-items-center gap-2" style="background-color: #FAF8F5;">
                                <span class="rounded-circle d-inline-block" style="width: 8px; height: 8px; background-color: #2E7D32;"></span>
                                <span class="fw-semibold" style="color: #2E7D32; font-size: 0.8rem;">Disponible</span>
                            </div>
                        </div>

                        <!--Datos del producto-->
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <div>
                                    <p class="mb-1 text-uppercase" style="color: #c86d51; letter-spacing: 0.15em; font-weight: 600; font-size: 0.75rem;">
                                        CAFE
                                    </p>
                                    <h4 class="mb-0 fw-bold" style="color: #2B1E16; font-family: 'Playfair Display', serif;">
                                        Iced Caramel Latte
                                    </h4>
                                </div>
                                <h5 class="mb-0 fw-bold mt-2" style="color: #c86d51;">
                                    $30.97
                                </h5>
                            </div>
                            <p class="text-muted mb-0 mt-2" style="font-size: 0.95rem; line-height: 1.5;">
                                Espresso intenso sobre hielo, leche fría y salsa de caramelo dulce.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <!--Card de producto // este solo es de prueba para ver como se distribuye-->
                    <div class="card border-0 rounded-4 overflow-hidden shadow-sm h-100">
                        <!-- Contenedor de imagen + estado -->
                        <div class="position-relative">
                            <img src="imgStaticas/croassantLate.png" class="w-100" style="height: 280px; object-fit: cover;" alt="Iced Caramel">

                            <!--Estado del producto-->
                            <div class="rounded-pill position-absolute top-0 start-0 m-3 px-3 py-1 shadow-sm d-inline-flex align-items-center gap-2" style="background-color: #FAF8F5;">
                                <span class="rounded-circle d-inline-block" style="width: 8px; height: 8px; background-color: #df7944;"></span>
                                <span class="fw-semibold" style="color: #b36136; font-size: 0.8rem;">Quedan 3</span>
                            </div>
                        </div>

                        <!--Datos del producto-->
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <div>
                                    <p class="mb-1 text-uppercase" style="color: #c86d51; letter-spacing: 0.15em; font-weight: 600; font-size: 0.75rem;">
                                        CAFE
                                    </p>
                                    <h4 class="mb-0 fw-bold" style="color: #2B1E16; font-family: 'Playfair Display', serif;">
                                        Iced Caramel Latte
                                    </h4>
                                </div>
                                <h5 class="mb-0 fw-bold mt-2" style="color: #c86d51;">
                                    $30.97
                                </h5>
                            </div>
                            <p class="text-muted mb-0 mt-2" style="font-size: 0.95rem; line-height: 1.5;">
                                Espresso intenso sobre hielo, leche fría y salsa de caramelo dulce.
                            </p>
                        </div>
                    </div>
                </div>
            </div>

        </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<style>
    .btn-filtro-cafe {
        color: #c86d51;
        background-color: #FFFFFF;
        border: 1px solid rgba(43, 30, 22, 0.15);
        transition: all 0.2s ease-in-out;
    }

    .btn-filtro-cafe:hover{
        background-color: #ffffff;
        color: #3c2a21 !important;
        border-color: #ffffff;
    }
    .btn-filtro-cafe.active {
        background-color: #3c2a21;
        color: #FFFFFF !important;
        border-color: #3c2a21;
    }
</style>