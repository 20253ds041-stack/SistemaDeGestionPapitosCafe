package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.UsuarioDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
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

    private void validarUsuarioBase(UsuarioBean nuevo) {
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

        nuevo.setNombre(nuevo.getNombre().trim());
        nuevo.setApellidos(nuevo.getApellidos().trim());
        nuevo.setCorreo(nuevo.getCorreo().trim());
    }

    public Long registrarCliente(UsuarioBean nuevo) {
        validarUsuarioBase(nuevo);

        Long idUsuario = dao.registrarCliente(nuevo);
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("No se pudo crear la cuenta del cliente.");
        }
        return idUsuario;
    }

    public Long registrarEmpleado(UsuarioBean nuevo, int idSucursal) {
        validarUsuarioBase(nuevo);

        if (idSucursal <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una sucursal válida.");
        }

        Long idUsuario = dao.registrarEmpleado(nuevo, idSucursal);
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("No se pudo registrar el empleado.");
        }
        return idUsuario;
    }
    
    public boolean actualizarEmpleado(long idUsuario, String nombre, String apellido, String correo, int idSucursal) {
        if (idUsuario <= 0) {
            throw new IllegalArgumentException("Empleado no válido.");
        }
        if (nombre == null || nombre.trim().length() < 2) {
            throw new IllegalArgumentException("El nombre debe tener al menos 2 caracteres.");
        }
        if (apellido == null || apellido.trim().length() < 2) {
            throw new IllegalArgumentException("El apellido debe tener al menos 2 caracteres.");
        }
        if (correo == null || !correo.trim().contains("@")) {
            throw new IllegalArgumentException("Ingresa un correo electrónico válido.");
        }
        if (idSucursal <= 0) {
            throw new IllegalArgumentException("Selecciona una sucursal válida.");
        }

        boolean usuarioActualizado = dao.actualizarUsuario(idUsuario, nombre.trim(), apellido.trim(), null, correo.trim());
        if (!usuarioActualizado) {
            throw new IllegalArgumentException("No se pudo actualizar la información (verifica que el correo no esté duplicado).");
        }

        return dao.actualizarSucursalEmpleado(idUsuario, idSucursal);
    }

    public BaristaDto obtenerEmpleadoPorId(long idUsuario) {
        return dao.obtenerEmpleadoPorId(idUsuario);
    }
}