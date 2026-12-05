package mx.edu.utez.sistemagestiondepapitoscafe.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;

import java.io.IOException;

import jakarta.servlet.http.HttpServlet;

@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "todo";
        }

        switch (action) {
            case "todo":
                todo(req, res);
                break;
            default:
                todo(req, res);
                break;
        }
    }

    private void todo(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        ProductoService productoService = new ProductoService();
        String categoria = req.getParameter("categoria");
        Lista listp = productoService.listP(categoria);

        req.setAttribute("listp", listp);
        req.getRequestDispatcher("index.jsp").forward(req, res);
    }
}
