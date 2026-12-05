package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.SucursalService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.UsuarioService;

import javax.swing.*;
import java.io.IOException;
@WebServlet(name = "UsuarioServlet", urlPatterns = {"/usuario"})
public class UsuarioServlet extends HttpServlet {
    private final SucursalService sucursalService=new SucursalService();
    private static final UsuarioService service = new UsuarioService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "iniciarSesion";
        }

        switch (action) {
            case "iniciarSesion":
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
            case "cliente":
                req.getRequestDispatcher("/WEB-INF/crearCuenta.jsp").forward(req, res);
                break;
            case "empleado":
                Lista<SucursalBean>lista=sucursalService.listarSucursales();
                req.setAttribute("sucursales",lista);
                req.getRequestDispatcher("/WEB-INF/agregarEmpleado.jsp").forward(req, res);
                break;
            case "cerrarSesion":
                HttpSession session = req.getSession(false);
                if (session != null) {
                    session.invalidate();
                }
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
            default:
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String accion = req.getParameter("accion");
        if (accion == null) {
            req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
            return;
        }

        switch (accion) {
            case "inicio":
                irInicio(req,res);
                break;
            case "login":
                iniciarSesion(req, res);
                break;
            case "registrar":
                registrarUsuario(req, res);
                break;
            default:
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
        }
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
                    req.getRequestDispatcher("/WEB-INF/barista.jsp").forward(req, res);
                    break;
                case "cliente":
                    ProductoService productoService = new ProductoService();
                    Lista listp = productoService.listP(null);
                    req.setAttribute("listp", listp);
                    req.getRequestDispatcher("/WEB-INF/productos.jsp").forward(req, res);
                    break;
                default:
                    req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                    break;
            }
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorLogin", ex.getMessage());
            req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
        }
    }

    private void registrarUsuario(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String nombre = req.getParameter("txtNombres");
        String apellido = req.getParameter("txtApellidos");
        String correo = req.getParameter("txtEmail");
        String contrasena = req.getParameter("txtPassword");

        String telefono = req.getParameter("txtTelefono");
        String puesto = req.getParameter("txtPuesto");
        String sucursalParam = req.getParameter("idSucursal");
        int idSucursal = (sucursalParam != null && !sucursalParam.isBlank()) ? Integer.parseInt(sucursalParam) : 1;

        HttpSession session = req.getSession(false);
        UsuarioBean usuarioActual = (session != null) ? (UsuarioBean) session.getAttribute("usuarioLogueado") : null;
        boolean esAdmin = (usuarioActual != null && "admin".equals(usuarioActual.getRol()));

        String rolAsignado = esAdmin ? "empleado" : "cliente";

        UsuarioBean nuevo = new UsuarioBean();
        nuevo.setNombre(nombre);
        nuevo.setApellidos(apellido);
        nuevo.setCorreo(correo);
        nuevo.setContrasena(contrasena);
        nuevo.setRol(rolAsignado);

        try {
            service.registrarUsuario(nuevo, telefono, puesto, idSucursal);

            if (esAdmin) {
                req.setAttribute("mensajeExito", "Empleado registrado correctamente.");
                req.getRequestDispatcher("/WEB-INF/adminPanel.jsp").forward(req, res);
            } else {
                req.setAttribute("mensajeExito", "Cuenta creada con éxito. Ahora inicia sesión.");
                req.getRequestDispatcher("/WEB-INF/productos.jsp").forward(req, res);
            }
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorRegistro", ex.getMessage());
            String vistaDestino = esAdmin ? "/WEB-INF/agregarEmpleado.jsp" : "/WEB-INF/crearCuenta.jsp";
            req.getRequestDispatcher(vistaDestino).forward(req, res);
        }
    }
    private void irInicio(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        UsuarioBean usuario = (session != null) ? (UsuarioBean) session.getAttribute("usuarioLogueado") : null;

        if (usuario == null || usuario.getRol() == null) {
            req.getRequestDispatcher("/productos?action=guest").forward(req, res);
            return;
        }

        switch (usuario.getRol()) {
            case "admin":
                req.getRequestDispatcher("/WEB-INF/adminPanel.jsp").forward(req, res);
                break;
            case "empleado":
                req.getRequestDispatcher("/WEB-INF/empleado/pedidos.jsp").forward(req, res);
                break;
            case "cliente":
                req.getRequestDispatcher("/productos").forward(req, res);
                break;
            default:
                req.getRequestDispatcher("/productos?action=guest").forward(req, res);
                break;
        }
    }
}