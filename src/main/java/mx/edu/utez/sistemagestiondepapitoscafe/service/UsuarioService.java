package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.UsuarioDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
public class UsuarioService {

    private final UsuarioDao dao = new UsuarioDao();

    public UsuarioBean verificarUsuario(String correo, String contrasena) {
        if (correo == null || correo.trim().isBlank()) {
            throw new IllegalArgumentException("Debe ingresar su correo electrónico.");
        }
        if (contrasena == null || contrasena.trim().isBlank()) {
            throw new IllegalArgumentException("Debe ingresar su contraseña.");
        }

        UsuarioBean usuario = dao.verificarUsuario(correo.trim(), contrasena);
        if (usuario == null) {
            throw new IllegalArgumentException("Correo o contraseña incorrectos.");
        }
        return usuario;
    }

    public Long registrarUsuario(UsuarioBean nuevo, String telefono, String puesto, int idSucursal) {
        if (nuevo == null) {
            throw new IllegalArgumentException("Datos de usuario inválidos.");
        }
        if (nuevo.getNombre() == null || nuevo.getNombre().trim().isBlank()) {
            throw new IllegalArgumentException("Debe colocar su nombre.");
        }
        if (nuevo.getApellidos() == null || nuevo.getApellidos().trim().isBlank()) {
            throw new IllegalArgumentException("Debe colocar su apellido.");
        }
        if (nuevo.getCorreo() == null || nuevo.getCorreo().trim().isBlank()) {
            throw new IllegalArgumentException("Debe colocar un correo.");
        }
        if (nuevo.getContrasena() == null || nuevo.getContrasena().trim().isBlank()) {
            throw new IllegalArgumentException("Debe colocar una contraseña.");
        }


       if ("empleado".equals(nuevo.getRol())) {
            if (puesto == null || puesto.trim().isBlank()) {
                throw new IllegalArgumentException("Debe colocar el puesto del empleado.");
            }
            if (idSucursal <= 0) {
                throw new IllegalArgumentException("Debe seleccionar una sucursal válida.");
            }
            puesto = puesto.trim();
        }

        nuevo.setNombre(nuevo.getNombre().trim());
        nuevo.setApellidos(nuevo.getApellidos().trim());
        nuevo.setCorreo(nuevo.getCorreo().trim());

        Long idUsuario = dao.guardarCompleto(nuevo, telefono, puesto, idSucursal);
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("No se pudo crear el usuario.");
        }

        return idUsuario;
    }
}