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

        if (session.getAttribute("errorProducto") != null) {
            req.setAttribute("errorProducto", session.getAttribute("errorProducto"));
            session.removeAttribute("errorProducto");
        }
        if (session.getAttribute("exitoProducto") != null) {
            req.setAttribute("exitoProducto", session.getAttribute("exitoProducto"));
            session.removeAttribute("exitoProducto");
        }

        Lista<SucursalBean> sucursales = sucursalDao.listarSucursales();
        Lista<ProductoBean> catalogoGlobal = productoService.listarTodosAdmin();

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

        String accion = req.getParameter("accion");
        if (accion == null || accion.isBlank()) {
            accion = "registrar";
        }

        try {
            switch (accion) {
                case "registrar":
                    registrar(req, session);
                    break;
                case "editar":
                    editar(req, session);
                    break;
                case "activar":
                    activar(req, session);
                    break;
                case "desactivar":
                    desactivar(req, session);
                    break;
                default:
                    session.setAttribute("errorProducto", "Acción no válida.");
                    break;
            }
        } catch (IllegalArgumentException ex) {
            session.setAttribute("errorProducto", ex.getMessage());
        }

        res.sendRedirect(req.getContextPath() + "/admin/productos");
    }
    private void activar(HttpServletRequest req, HttpSession session) {
        int id = Integer.parseInt(req.getParameter("idProducto"));
        if (productoService.activarProducto(id)) {
            session.setAttribute("exitoProducto", "Producto reactivado en el catálogo.");
        }
    }
    private void registrar(HttpServletRequest req, HttpSession session) {
        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        String categoria = req.getParameter("categoria");
        String urlImagen = req.getParameter("urlImagen");

        float precio = 0f;
        try {
            precio = Float.parseFloat(req.getParameter("precio"));
        } catch (NumberFormatException ignored) {
        }

        boolean creado = productoService.registrarProducto(nombre, descripcion, precio, categoria, urlImagen);
        if (creado) {
            session.setAttribute("exitoProducto", "Producto registrado correctamente en el catálogo.");
        } else {
            session.setAttribute("errorProducto", "No se pudo guardar el producto en la base de datos.");
        }
    }

    private void editar(HttpServletRequest req, HttpSession session) {
        int id = Integer.parseInt(req.getParameter("idProducto"));
        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        String categoria = req.getParameter("categoria");
        String urlImagen = req.getParameter("urlImagen");
        float precio = Float.parseFloat(req.getParameter("precio"));

        if (productoService.actualizarProducto(id, nombre, descripcion, precio, categoria, urlImagen)) {
            session.setAttribute("exitoProducto", "Producto actualizado correctamente.");
        }
    }

    private void desactivar(HttpServletRequest req, HttpSession session) {
        int id = Integer.parseInt(req.getParameter("idProducto"));

        if (productoService.desactivarProducto(id)) {
            session.setAttribute("exitoProducto", "Producto retirado del catálogo activo.");
        }
    }
}