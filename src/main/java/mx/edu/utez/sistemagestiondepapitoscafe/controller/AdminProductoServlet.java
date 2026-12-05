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

        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        String categoria = req.getParameter("categoria");
        String urlImagen = req.getParameter("urlImagen");

        float precio = 0f;
        try {
            precio = Float.parseFloat(req.getParameter("precio"));
        } catch (NumberFormatException ignored) {}

        boolean creado = productoService.registrarProducto(nombre, descripcion, precio, categoria, urlImagen);

        if (creado) {
            res.sendRedirect(req.getContextPath() + "/admin/productos?exito=1");
        } else {
            res.sendRedirect(req.getContextPath() + "/admin/productos?error=1");
        }
    }
}