<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 11/14/2026
  Time: 6:46 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bootstrap demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html {
            scrollbar-gutter: stable;
        }
    </style>

</head>
<body>
<!-- Barra superior -->
<nav class="navbar navbar-expand-lg border-bottom" style="background-color: #FAF8F5">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-3 py-0 my-0"
           href="${pageContext.request.contextPath}/productos?action=guest">
            <img src="${pageContext.request.contextPath}/imgStaticas/papitosLogos.png"
                 alt="Logo The Papito's"
                 style="width: 100px; height: 100px; object-fit: contain;">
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
</body>
</html>