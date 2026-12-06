package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.ProductoService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.SucursalService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.UsuarioService;

import java.io.IOException;
@WebServlet(name = "UsuarioServlet", urlPatterns = {"/usuario"})
public class UsuarioServlet extends HttpServlet {
    private final UsuarioService service = new UsuarioService();
    private final SucursalService sucursalService=new SucursalService();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "iniciarSesion";
        }
        HttpSession session = req.getSession(false);
        UsuarioBean usuarioLogueado = (session != null)
                ? (UsuarioBean) session.getAttribute("usuarioLogueado")
                : null;

        switch (action) {
            case "inicio":
                redirigirSegunRol(usuarioLogueado, req, res);
                break;
            case "iniciarSesion":
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
            case "cliente":
                req.getRequestDispatcher("/WEB-INF/crearCuenta.jsp").forward(req, res);
                break;
            case "editarEmpleado":
                long idEmp = Long.parseLong(req.getParameter("id"));
                BaristaDto empleado = service.obtenerEmpleadoPorId(idEmp);
                if (empleado == null) {
                    res.sendRedirect(req.getContextPath() + "/admin?action=empleado");
                    return;
                }
                req.setAttribute("empleado", empleado);
                req.setAttribute("sucursales", sucursalService.listarSucursales());
                req.getRequestDispatcher("/WEB-INF/editarEmpleado.jsp").forward(req, res);
                break;
            case "cerrarSesion":
                if (session != null) {
                    session.invalidate();
                }
                res.sendRedirect(req.getContextPath() + "/usuario?action=iniciarSesion");
                break;
            default:
                res.sendRedirect(req.getContextPath() + "/productos?action=guest");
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
            case "login":
                iniciarSesion(req, res);
                break;
            case "registrar":
                registrarCliente(req, res);
                break;
            case "actualizarEmpleado":
                actualizarEmpleado(req, res);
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
            res.sendRedirect(req.getContextPath() + "/usuario?action=inicio");

        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorLogin", ex.getMessage());
            req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
        }
    }

    private void registrarCliente(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        UsuarioBean nuevo = new UsuarioBean();
        nuevo.setNombre(req.getParameter("txtNombres"));
        nuevo.setApellidos(req.getParameter("txtApellidos"));
        nuevo.setCorreo(req.getParameter("txtEmail"));
        nuevo.setContrasena(req.getParameter("txtPassword"));
        nuevo.setRol("cliente");

        try {
            service.registrarCliente(nuevo);
            req.setAttribute("mensajeExito", "Cuenta creada con éxito. Ahora inicia sesión.");
            req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorRegistro", ex.getMessage());
            req.getRequestDispatcher("/WEB-INF/crearCuenta.jsp").forward(req, res);
        }
    }

    private void redirigirSegunRol(UsuarioBean usuarioLogueado, HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (usuarioLogueado == null || usuarioLogueado.getRol() == null) {
            res.sendRedirect(req.getContextPath() + "/productos");
            return;
        }

        switch (usuarioLogueado.getRol()) {
            case "admin":
                req.getRequestDispatcher("/WEB-INF/adminPanel.jsp").forward(req, res);
                break;
            case "empleado":
                res.sendRedirect(req.getContextPath() + "/BaristaServlet");
                break;
            case "cliente":
                ProductoService productoService = new ProductoService();
                Lista listp = productoService.listP(null);
                req.setAttribute("listp", listp);
                req.setAttribute("sucursales", sucursalService.listarSucursales());
                req.getRequestDispatcher("/WEB-INF/productos.jsp").forward(req, res);
                break;
            default:
                res.sendRedirect(req.getContextPath() + "/productos");
                break;
        }
    }
    private void actualizarEmpleado(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        long idUsuario = Long.parseLong(req.getParameter("idUsuario"));
        String nombre = req.getParameter("txtNombres");
        String apellido = req.getParameter("txtApellidos");
        String correo = req.getParameter("txtEmail");

        int idSucursal = 0;
        try {
            idSucursal = Integer.parseInt(req.getParameter("idSucursal"));
        } catch (NumberFormatException ignored) {}

        try {
            service.actualizarEmpleado(idUsuario, nombre, apellido, correo, idSucursal);
            req.getSession().setAttribute("mensajeExito", "Datos del empleado actualizados correctamente.");
            res.sendRedirect(req.getContextPath() + "/admin?action=empleado");
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorEdicion", ex.getMessage());
            req.setAttribute("empleado", service.obtenerEmpleadoPorId(idUsuario));
            req.setAttribute("sucursales", sucursalService.listarSucursales());
            req.getRequestDispatcher("/WEB-INF/editarEmpleado.jsp").forward(req, res);
        }
    }
}