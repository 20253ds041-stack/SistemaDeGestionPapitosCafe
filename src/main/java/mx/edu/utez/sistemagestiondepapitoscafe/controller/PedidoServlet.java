package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Pila;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.PedidoService;

import java.io.IOException;

@WebServlet(name = "PedidoServlet", urlPatterns = {"/PedidoServlet", "/pedido"})
public class PedidoServlet extends HttpServlet {

    private final PedidoService pedidoService = new PedidoService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "historial";
        }

        switch (action) {
            case "historial":
            default:
                mostrarHistorial(req, res);
                break;
        }
    }

    private void mostrarHistorial(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        UsuarioBean usuario = (session != null) ? (UsuarioBean) session.getAttribute("usuarioLogueado") : null;

        if (usuario == null) {
            res.sendRedirect(req.getContextPath() + "/usuario?action=iniciarSesion");
            return;
        }

        Pila<Pedido> historialPedidos = pedidoService.obtenerHistorialCliente(usuario.getId());
        req.setAttribute("historialPedidos", historialPedidos);
        req.getRequestDispatcher("/WEB-INF/historialPedido.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        UsuarioBean usuario = (session != null) ? (UsuarioBean) session.getAttribute("usuarioLogueado") : null;

        if (usuario == null) {
            res.sendRedirect(req.getContextPath() + "/usuario?action=iniciarSesion");
            return;
        }

        long idSucursal = 1;
        try {
            idSucursal = Long.parseLong(req.getParameter("idSucursal"));
        } catch (NumberFormatException ignored) {}

        double total = 0.0;
        try {
            total = Double.parseDouble(req.getParameter("totalPedido"));
        } catch (NumberFormatException ignored) {}

        String metodoPago = req.getParameter("metodoPago");
        String itemsData = req.getParameter("itemsData");

        boolean guardado = pedidoService.crearPedido(usuario, idSucursal, metodoPago, total, itemsData);

        if (guardado) {
            res.sendRedirect(req.getContextPath() + "/PedidoServlet?action=historial");
        } else {
            res.sendRedirect(req.getContextPath() + "/productos?idSucursal=" + idSucursal + "&error=pedido");
        }
    }

}