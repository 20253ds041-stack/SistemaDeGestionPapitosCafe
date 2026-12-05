package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.*;
public class UsuarioDao {
    private final String sql_verificarUsuario =
            "SELECT id, correo, rol, nombre, apellido FROM Usuario WHERE correo = ? AND contrasena = SHA2(?, 256) AND activo = 1";

    private final String sql_insertarUsuario =
            "INSERT INTO Usuario (nombre, apellido, correo, contrasena, rol, activo) VALUES (?, ?, ?, SHA2(?, 256), ?, 1)";

    private final String sql_actualizarConClave =
            "UPDATE Usuario SET nombre = ?, apellido = ?, correo = ?, contrasena = SHA2(?, 256) WHERE id = ?";

    private final String sql_actualizarSinClave =
            "UPDATE Usuario SET nombre = ?, apellido = ?, correo = ? WHERE id = ?";

    public long guardar(UsuarioBean usr) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(sql_insertarUsuario, Statement.RETURN_GENERATED_KEYS)) {

            prs.setString(1, usr.getNombre());
            prs.setString(2, usr.getApellidos());
            prs.setString(3, usr.getCorreo());
            prs.setString(4, usr.getContrasena());

            if (usr.getRol() != null) {
                prs.setString(5, usr.getRol());
            } else {
                prs.setString(5, "cliente");
            }

            int filas = prs.executeUpdate();
            if (filas > 0) {
                try (ResultSet rs = prs.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getLong(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public UsuarioBean verificarUsuario(String correo, String contrasena) {
        UsuarioBean encontrado = null;

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_verificarUsuario)) {

            prs.setString(1, correo);
            prs.setString(2, contrasena);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    encontrado = new UsuarioBean();
                    encontrado.setId(rs.getLong("id"));
                    encontrado.setCorreo(rs.getString("correo"));
                    encontrado.setRol(rs.getString("rol"));
                    encontrado.setNombre(rs.getString("nombre"));
                    encontrado.setApellidos(rs.getString("apellido"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return encontrado;
    }

    public boolean actualizarUsuario(Long idUsuario, String nombre, String apellido, String contrasena, String correo) {
        boolean cambiaClave = (contrasena != null && !contrasena.trim().isEmpty());
        String sql = cambiaClave ? sql_actualizarConClave : sql_actualizarSinClave;

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, nombre);
            prs.setString(2, apellido);
            prs.setString(3, correo);

            if (cambiaClave) {
                prs.setString(4, contrasena);
                prs.setLong(5, idUsuario);
            } else {
                prs.setLong(4, idUsuario);
            }

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}