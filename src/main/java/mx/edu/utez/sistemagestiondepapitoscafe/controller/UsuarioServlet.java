package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.BaristaService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.UsuarioService;

import javax.swing.*;
import java.io.IOException;

@WebServlet(name = "UsuarioServlet", urlPatterns = {"/usuario"})
public class UsuarioServlet extends HttpServlet {
    private static UsuarioService service=new UsuarioService();
    private static BaristaService baristaService=new BaristaService();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "iniciarSesion";
        }

        switch (action) {
            case "iniciarSesion":
                iniciar(req, res);
                break;
            default:
                iniciar(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String accion = req.getParameter("accion");
        if (accion == null) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        switch (accion) {
            case "login":
                iniciarSesion(req, res);
                break;
            case "registrar":
                // registrarCliente(req, res);
                break;
            case "actualizar":
                // actualizarPerfil(req, res);
                break;
            default:
                res.sendRedirect(req.getContextPath() + "/index.jsp");
                break;
        }
    }
    private void iniciar(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req,res);

    }
    private void iniciarSesion(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String correo = req.getParameter("txtEmail");
        String contrasena = req.getParameter("txtPassword");

        try {
            UsuarioBean usuarioLogueado = service.verificarUsuario(correo, contrasena);

            HttpSession session = req.getSession();
            session.setAttribute("usuarioLogueado", usuarioLogueado);

            switch (usuarioLogueado.getRol()) {
                case "admin":
                req.getRequestDispatcher("/WEB-INF/adminPanel.jsp").forward(req, res);
                break;
                case "empleado":
                    HttpSession sessionEmpleado = req.getSession();
                    int idSucursal = (sessionEmpleado.getAttribute("idSucursal") != null)
                            ? (int) sessionEmpleado.getAttribute("idSucursal")
                            : 1;
                    ListaEnlazada<Pedido> listaPedidos = baristaService.obtenerPedidosSucursal(idSucursal);
                    ListaEnlazada<Inventario> listaInventario = baristaService.obtenerInventarioSucursal(idSucursal);

                    req.setAttribute("listaPedidos", listaPedidos);
                    req.setAttribute("listaInventario", listaInventario);

                    req.getRequestDispatcher("/WEB-INF/barista.jsp").forward(req, res);
                    break;
                case "cliente":
                    ProductoService productoService = new ProductoService();
                    Lista listp = productoService.listP(null);
                    req.setAttribute("listp", listp);
                    req.getRequestDispatcher("/WEB-INF/productos.jsp").forward(req, res);
                    break;
                default:
                    iniciar(req, res);
                    break;
            }
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorLogin", ex.getMessage());
            req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
        }
    }


}
