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
@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    private final ProductoService productoService = new ProductoService();
    private final SucursalDao sucursalDao = new SucursalDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "todo";
        }

        switch (action) {
            case "todo":
            default:
                todo(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doGet(req, res);
    }

    private void todo(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        boolean logueado = (session != null && session.getAttribute("usuarioLogueado") != null);

        if (!logueado) {
            String categoria = req.getParameter("categoria");
            Lista<ProductoBean> listp = productoService.listP(categoria);
            req.setAttribute("listp", listp);
            req.setAttribute("categoriaActiva", categoria);
            req.getRequestDispatcher("index.jsp").forward(req, res);
            return;
        }

        if (session.getAttribute("errorPedido") != null) {
            req.setAttribute("errorPedido", session.getAttribute("errorPedido"));
            session.removeAttribute("errorPedido");
        }

        Lista<SucursalBean> sucursales = sucursalDao.listarSucursales();

        long idSucursal = 1;
        String paramSucursal = req.getParameter("idSucursal");
        if (paramSucursal != null && !paramSucursal.trim().isEmpty()) {
            try {
                idSucursal = Long.parseLong(paramSucursal.trim());
                session.setAttribute("idSucursalCliente", idSucursal);
            } catch (NumberFormatException ignored) {}
        } else if (session.getAttribute("idSucursalCliente") != null) {
            idSucursal = (long) session.getAttribute("idSucursalCliente");
        } else {
            for (SucursalBean s : sucursales) {
                idSucursal = s.getId();
                break;
            }
        }

        Lista<ProductoBean> listp = productoService.listarPorSucursal(idSucursal);

        String buscar = req.getParameter("buscar");
        if (buscar != null && !buscar.trim().isEmpty()) {
            listp = productoService.buscarBinaria(listp, buscar);
        }

        req.setAttribute("sucursales", sucursales);
        req.setAttribute("idSucursalSeleccionada", idSucursal);
        req.setAttribute("textoBuscado", buscar != null ? buscar : "");
        req.setAttribute("listp", listp);

        req.getRequestDispatcher("/WEB-INF/productos.jsp").forward(req, res);
    }
}