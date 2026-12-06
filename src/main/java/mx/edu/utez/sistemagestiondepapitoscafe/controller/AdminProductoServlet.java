package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.dao.SucursalDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;

import java.io.IOException;
@WebServlet(name = "AdminProductoServlet", urlPatterns = {"/admin/productos"})
public class AdminProductoServlet extends HttpServlet {

    private final ProductoService productoService = new ProductoService();
    private final SucursalDao sucursalDao = new SucursalDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuarioLogueado") == null) {
            res.sendRedirect(req.getContextPath() + "/usuario?action=iniciarSesion");
            return;
        }

        // Recuperar mensajes flash de sesión si existen
        if (session.getAttribute("errorProducto") != null) {
            req.setAttribute("errorProducto", session.getAttribute("errorProducto"));
            session.removeAttribute("errorProducto");
        }
        if (session.getAttribute("exitoProducto") != null) {
            req.setAttribute("exitoProducto", session.getAttribute("exitoProducto"));
            session.removeAttribute("exitoProducto");
        }

        Lista<SucursalBean> sucursales = sucursalDao.listarSucursales();
        Lista<ProductoBean> catalogoGlobal = productoService.listP(null);

        String buscar = req.getParameter("buscar");
        if (buscar != null && !buscar.trim().isEmpty()) {
            catalogoGlobal = productoService.buscarBinaria(catalogoGlobal, buscar);
        }

        req.setAttribute("listaSucursales", sucursales);
        req.setAttribute("idSucursalSeleccionada", req.getParameter("idSucursal"));
        req.setAttribute("textoBuscado", buscar != null ? buscar : "");
        req.setAttribute("listp", catalogoGlobal);

        req.getRequestDispatcher("/WEB-INF/adminProductos.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();

        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        String categoria = req.getParameter("categoria");
        String urlImagen = req.getParameter("urlImagen");

        float precio = 0f;
        try {
            precio = Float.parseFloat(req.getParameter("precio"));
        } catch (NumberFormatException ignored) {}

        try {
            boolean creado = productoService.registrarProducto(nombre, descripcion, precio, categoria, urlImagen);
            if (creado) {
                session.setAttribute("exitoProducto", "Producto registrado correctamente en el catálogo.");
                res.sendRedirect(req.getContextPath() + "/admin/productos?exito=1");
            } else {
                session.setAttribute("errorProducto", "No se pudo guardar el producto en la base de datos.");
                res.sendRedirect(req.getContextPath() + "/admin/productos?error=1");
            }
        } catch (IllegalArgumentException ex) {
            session.setAttribute("errorProducto", ex.getMessage());
            res.sendRedirect(req.getContextPath() + "/admin/productos?error=duplicado");
        }
    }
}