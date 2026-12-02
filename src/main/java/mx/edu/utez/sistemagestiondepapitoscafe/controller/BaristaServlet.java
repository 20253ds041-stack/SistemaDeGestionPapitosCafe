package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.sevice.BaristaService;

import java.io.IOException;

@WebServlet(name = "BaristaServlet", urlPatterns = {"/BaristaServlet"})
public class BaristaServlet extends HttpServlet {

    private final BaristaService baristaService = new BaristaService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int idSucursal = (session.getAttribute("idSucursal") != null)
                ? (int) session.getAttribute("idSucursal")
                : 1;

        ListaEnlazada<Pedido> listaPedidos = baristaService.obtenerPedidosSucursal(idSucursal);
        ListaEnlazada<Inventario> listaInventario = baristaService.obtenerInventarioSucursal(idSucursal);

        request.setAttribute("listaPedidos", listaPedidos);
        request.setAttribute("listaInventario", listaInventario);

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
        }

        response.sendRedirect("BaristaServlet");
    }
}