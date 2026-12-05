package mx.edu.utez.sistemagestiondepapitoscafe.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;

import java.io.IOException;

import jakarta.servlet.http.HttpServlet;
@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    private final ProductoService productoService = new ProductoService();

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
        // Permite recibir forward desde UsuarioServlet al iniciar sesión como cliente
        doGet(req, res);
    }

    private void todo(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String categoria = req.getParameter("categoria");
        Lista<ProductoBean> listp = productoService.listP(categoria);

        req.setAttribute("listp", listp);
        req.setAttribute("categoriaActiva", categoria);

        HttpSession session = req.getSession(false);
        boolean logueado = (session != null && session.getAttribute("usuarioLogueado") != null);

        String vista = logueado ? "/WEB-INF/productos.jsp" : "index.jsp";
        req.getRequestDispatcher(vista).forward(req, res);
    }
}