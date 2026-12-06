package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.BaristaService;

import java.io.IOException;

@WebServlet(name = "BaristaServlet", urlPatterns = {"/BaristaServlet"})
public class BaristaServlet extends HttpServlet {

    private final ProductoService productoService = new ProductoService();
    private final BaristaService baristaService = new BaristaService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String paramSucursal = request.getParameter("idSucursal");
        if (paramSucursal != null && !paramSucursal.isEmpty()) {
            try {
                session.setAttribute("idSucursal", Integer.parseInt(paramSucursal));
            } catch (NumberFormatException ignored) {}
        }

        int idSucursal = (session.getAttribute("idSucursal") != null)
                ? (int) session.getAttribute("idSucursal")
                : 1;

        ListaEnlazada<Pedido> listaPedidos = baristaService.obtenerPedidosSucursal(idSucursal);
        ListaEnlazada<Inventario> listaInventario = baristaService.obtenerInventarioSucursal(idSucursal);
        Lista<ProductoBean> listaCatalogo = productoService.listP(null);

        request.setAttribute("listaPedidos", listaPedidos);
        request.setAttribute("listaInventario", listaInventario);
        request.setAttribute("listaCatalogo", listaCatalogo);
        request.setAttribute("idSucursal", idSucursal);

        request.getRequestDispatcher("/WEB-INF/barista.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("cambiarEstado".equals(accion)) {
            int idPedido = Integer.parseInt(request.getParameter("idPedido"));
            String nuevoEstado = request.getParameter("nuevoEstado");

            baristaService.actualizarEstadoPedido(idPedido, nuevoEstado);
            response.sendRedirect("BaristaServlet");
            return;
        }

        if ("agregarStock".equals(accion)) {
            int idCatalogo = Integer.parseInt(request.getParameter("idCatalogo"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            HttpSession session = request.getSession(false);
            int idSucursal = (session != null && session.getAttribute("idSucursal") != null)
                    ? (int) session.getAttribute("idSucursal")
                    : 1;

            String paramSucursal = request.getParameter("idSucursal");
            if (paramSucursal != null && !paramSucursal.isEmpty()) {
                try {
                    idSucursal = Integer.parseInt(paramSucursal);
                } catch (NumberFormatException ignored) {}
            }

            baristaService.agregarExistenciasSucursal(idCatalogo, idSucursal, cantidad);
            response.sendRedirect("BaristaServlet?tab=catalogo");
            return;
        }

        response.sendRedirect("BaristaServlet");
    }
}