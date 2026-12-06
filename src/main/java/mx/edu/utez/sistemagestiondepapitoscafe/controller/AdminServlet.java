package mx.edu.utez.sistemagestiondepapitoscafe.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.service.BaristaService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.SucursalService;
import mx.edu.utez.sistemagestiondepapitoscafe.service.UsuarioService;

import java.io.IOException;
@WebServlet(name = "AdminServlet", urlPatterns = {"/admin"})
public class AdminServlet extends HttpServlet {
    private final SucursalService sucursalService = new SucursalService();
    private final BaristaService barista = new BaristaService();
    private final UsuarioService usuarioService = new UsuarioService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Lista<SucursalBean> lista = sucursalService.listarSucursales();
        req.setAttribute("sucursales", lista);
        HttpSession session = req.getSession(false);
        String action = req.getParameter("action");
        if (action == null) {
            action = "iniciarSesion";
        }

        switch (action) {
            case "inicio":
                req.getRequestDispatcher("/WEB-INF/adminPanel.jsp").forward(req, res);
                break;
            case "iniciarSesion":
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
            case "empleado":
                if (session != null && session.getAttribute("mensajeExito") != null) {
                    req.setAttribute("mensajeExito", session.getAttribute("mensajeExito"));
                    session.removeAttribute("mensajeExito");
                }
                String q = req.getParameter("q");
                Lista<BaristaDto> empleados = barista.listarBaristas(q);
                req.setAttribute("empleados", empleados);
                req.getRequestDispatcher("/WEB-INF/adminEmpleados.jsp").forward(req, res);
                break;
            case "sucursal":
                req.getRequestDispatcher("/WEB-INF/adminSucursales.jsp").forward(req, res);
                break;
            case "editarSucursal":
                String idParam = req.getParameter("id");
                if (idParam == null || idParam.isBlank()) {
                    res.sendRedirect(req.getContextPath() + "/admin?action=sucursal");
                    return;
                }
                try {
                    long idSuc = Long.parseLong(idParam);
                    SucursalBean suc = sucursalService.obtenerPorId(idSuc);
                    if (suc == null) {
                        res.sendRedirect(req.getContextPath() + "/admin?action=sucursal");
                        return;
                    }
                    req.setAttribute("sucursal", suc);
                    req.getRequestDispatcher("/WEB-INF/editarSucursal.jsp").forward(req, res);
                } catch (NumberFormatException e) {
                    res.sendRedirect(req.getContextPath() + "/admin?action=sucursal");
                }
                break;
            case "agregar":
                req.getRequestDispatcher("/WEB-INF/agregarSucursal.jsp").forward(req, res);
                break;
            case "registrar":
                req.getRequestDispatcher("/WEB-INF/agregarEmpleado.jsp").forward(req, res);
                break;
            case "cerrarSesion":
                if (session != null) {
                    session.invalidate();
                }
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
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
            case "registrar":
                registrar(req, res);
                break;
            case "agregar":
                agregar(req, res);
                break;
            case "editarSucursal":
            case "editar":
                editarSucursal(req, res);
                break;
            default:
                req.getRequestDispatcher("/WEB-INF/iniciarSesion.jsp").forward(req, res);
                break;
        }
    }

    private void agregar(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String calle = req.getParameter("txtCalle");
        String estado = req.getParameter("txtEstado");
        String municipio = req.getParameter("txtMunicipio");
        SucursalBean sucursalBean = new SucursalBean();
        sucursalBean.setCalle(calle);
        sucursalBean.setMunicipio(municipio);
        sucursalBean.setEstado(estado);

        try {
            sucursalService.registrar(sucursalBean);
            req.setAttribute("aceptado", "Se ha registrado correctamente");
            Lista<SucursalBean> lista = sucursalService.listarSucursales();
            req.setAttribute("sucursales", lista);
            req.getRequestDispatcher("/WEB-INF/adminSucursales.jsp").forward(req, res);
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorSucursal", ex.getMessage());
            req.getRequestDispatcher("/WEB-INF/agregarSucursal.jsp").forward(req, res);
        }
    }

    private void registrar(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        UsuarioBean nuevo = new UsuarioBean();
        nuevo.setNombre(req.getParameter("txtNombres"));
        nuevo.setApellidos(req.getParameter("txtApellidos"));
        nuevo.setCorreo(req.getParameter("txtEmail"));
        nuevo.setContrasena(req.getParameter("txtPassword"));
        nuevo.setRol("empleado");

        String sucursalParam = req.getParameter("idSucursal");
        int idSucursal = 0;
        try {
            if (sucursalParam != null && !sucursalParam.isBlank()) {
                idSucursal = Integer.parseInt(sucursalParam);
            }
        } catch (NumberFormatException ignored) {
            idSucursal = 0;
        }

        try {
            usuarioService.registrarEmpleado(nuevo, idSucursal);
            req.getSession().setAttribute("mensajeExito", "Empleado registrado correctamente.");
            res.sendRedirect(req.getContextPath() + "/admin?action=empleado");
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorRegistro", ex.getMessage());
            req.setAttribute("sucursales", sucursalService.listarSucursales());
            req.getRequestDispatcher("/WEB-INF/agregarEmpleado.jsp").forward(req, res);
        }
    }

    private void editarSucursal(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        SucursalBean sucursalBean = new SucursalBean();
        try {
            sucursalBean.setId(Long.parseLong(req.getParameter("idSucursal")));
        } catch (NumberFormatException e) {
            res.sendRedirect(req.getContextPath() + "/admin?action=sucursal");
            return;
        }

        sucursalBean.setEstado(req.getParameter("txtEstado"));
        sucursalBean.setMunicipio(req.getParameter("txtMunicipio"));
        sucursalBean.setCalle(req.getParameter("txtCalle"));

        try {
            sucursalService.actualizar(sucursalBean);
            req.setAttribute("aceptado", "Sucursal actualizada correctamente");
            req.setAttribute("sucursales", sucursalService.listarSucursales());
            req.getRequestDispatcher("/WEB-INF/adminSucursales.jsp").forward(req, res);
        } catch (IllegalArgumentException ex) {
            req.setAttribute("errorSucursal", ex.getMessage());
            req.setAttribute("sucursal", sucursalBean);
            req.getRequestDispatcher("/WEB-INF/editarSucursal.jsp").forward(req, res);
        }
    }
}