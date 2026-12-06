package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.*;
public class UsuarioDao {
    private final String sql_verificarUsuario =
            "SELECT id, correo, rol, nombre, apellido FROM Usuario WHERE correo = ? AND contrasena = SHA2(?, 256) AND activo = 1";

    private final String sql_insertarUsuario =
            "INSERT INTO Usuario (nombre, apellido, correo, contrasena, rol, activo) VALUES (?, ?, ?, SHA2(?, 256), ?, 1)";

    private final String sql_insertarCliente =
            "INSERT INTO Cliente (id_usuario) VALUES (?)";

    private final String sql_insertarEmpleado =
            "INSERT INTO Empleado (id_usuario, id_sucursal, codigoEmpleado) VALUES (?, ?, ?)";

    private final String sql_actualizarCodigoEmpleado =
            "UPDATE Empleado SET codigoEmpleado = ? WHERE id = ?";

    private final String sql_actualizarConClave =
            "UPDATE Usuario SET nombre = ?, apellido = ?, correo = ?, contrasena = SHA2(?, 256) WHERE id = ?";

    private final String sql_actualizarSinClave =
            "UPDATE Usuario SET nombre = ?, apellido = ?, correo = ? WHERE id = ?";

    private long insertarUsuarioBase(Connection con, UsuarioBean usr,String rol) throws SQLException {
        try (PreparedStatement prs = con.prepareStatement(sql_insertarUsuario, Statement.RETURN_GENERATED_KEYS)) {
            prs.setString(1, usr.getNombre());
            prs.setString(2, usr.getApellidos());
            prs.setString(3, usr.getCorreo());
            prs.setString(4, usr.getContrasena());
            prs.setString(5, rol);

            if (prs.executeUpdate() > 0) {
                try (ResultSet rs = prs.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getLong(1);
                    }
                }
            }
        }
        return 0;
    }
    public long registrarCliente(UsuarioBean usr) {
        Connection con = null;
        try {
            con = Conexion.getConexion();
            con.setAutoCommit(false);

            long idUsuario = insertarUsuarioBase(con, usr, "cliente");
            if (idUsuario <= 0) {
                con.rollback();
                return 0;
            }

            try (PreparedStatement prsCli = con.prepareStatement(sql_insertarCliente)) {
                prsCli.setLong(1, idUsuario);
                prsCli.executeUpdate();
            }

            con.commit();
            return idUsuario;
        } catch (SQLException e) {
            hacerRollback(con);
            if (e.getErrorCode() == 1062) {
                throw new IllegalArgumentException("Ese correo electrónico ya está registrado.");
            }
            throw new RuntimeException(e);
        } finally {
            cerrarConexion(con);
        }
    }



    public long registrarEmpleado(UsuarioBean usr, int idSucursal) {
        Connection con = null;
        try {
            con = Conexion.getConexion();
            con.setAutoCommit(false);

            long idUsuario = insertarUsuarioBase(con, usr, "empleado");
            if (idUsuario <= 0) {
                con.rollback();
                return 0;
            }


            long idEmpleado = 0;
            String codigoTemporal = "TMP-" + idUsuario;

            try (PreparedStatement prsEmp = con.prepareStatement(sql_insertarEmpleado, Statement.RETURN_GENERATED_KEYS)) {
                prsEmp.setLong(1, idUsuario);
                prsEmp.setInt(2, idSucursal);
                prsEmp.setString(3, codigoTemporal);
                prsEmp.executeUpdate();

                try (ResultSet rs = prsEmp.getGeneratedKeys()) {
                    if (rs.next()) {
                        idEmpleado = rs.getLong(1);
                    }
                }
            }

            if (idEmpleado <= 0) {
                con.rollback();
                return 0;
            }

            String codigoFinal = "EMP-" + idEmpleado;
            try (PreparedStatement prsCod = con.prepareStatement(sql_actualizarCodigoEmpleado)) {
                prsCod.setString(1, codigoFinal);
                prsCod.setLong(2, idEmpleado);
                prsCod.executeUpdate();
            }

            con.commit();
            return idUsuario;

        } catch (SQLException e) {
            hacerRollback(con);
            if (e.getErrorCode() == 1062) {
                throw new IllegalArgumentException("Ese correo electrónico ya está registrado.");
            }
            throw new RuntimeException(e);
        } finally {
            cerrarConexion(con);
        }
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
    public boolean actualizarSucursalEmpleado(long idUsuario, int idSucursal) {
        String sql = "UPDATE Empleado SET id_sucursal = ? WHERE id_usuario = ?";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSucursal);
            ps.setLong(2, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public BaristaDto obtenerEmpleadoPorId(long idUsuario) {
        String sql = "SELECT u.id, e.codigoEmpleado, u.nombre, u.apellido, u.correo, e.id_sucursal " +
                "FROM Usuario u " +
                "INNER JOIN Empleado e ON u.id = e.id_usuario " +
                "WHERE u.id = ? LIMIT 1";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BaristaDto dto = new BaristaDto();
                    dto.setId(rs.getLong("id"));
                    dto.setCodigoEmpleado(rs.getString("codigoEmpleado"));
                    dto.setNombre(rs.getString("nombre"));
                    dto.setApellido(rs.getString("apellido"));
                    dto.setCorreo(rs.getString("correo"));
                    dto.setIdSucursal(rs.getLong("id_sucursal"));
                    return dto;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    private void hacerRollback(Connection con) {
        if (con != null) {
            try { con.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
        }
    }

    private void cerrarConexion(Connection con) {
        if (con != null) {
            try { con.setAutoCommit(true); con.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
}