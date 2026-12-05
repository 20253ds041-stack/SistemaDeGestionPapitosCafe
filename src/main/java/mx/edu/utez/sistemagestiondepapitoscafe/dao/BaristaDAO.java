package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BaristaDAO {

    private static final String sql_listar_baristas_base =
            "SELECT u.id, u.nombre, u.apellido, u.correo, u.activo, " +
                    "e.codigoEmpleado, e.id_sucursal, " +
                    "CONCAT(s.municipio, ' - ', s.calle) AS sucursal " +
                    "FROM Empleado e " +
                    "INNER JOIN Usuario u ON e.id_usuario = u.id " +
                    "INNER JOIN Sucursal s ON e.id_sucursal = s.id " +
                    "WHERE u.rol = 'empleado' ";

    public Lista<BaristaDto> listarTodos(String busqueda) {
        Lista<BaristaDto> lista = new Lista<>();
        boolean filtrar = (busqueda != null && !busqueda.trim().isEmpty());

        String sql = sql_listar_baristas_base +
                (filtrar ? "AND (e.codigoEmpleado LIKE ? OR u.nombre LIKE ? OR u.apellido LIKE ? OR u.correo LIKE ?) " : "") +
                "ORDER BY u.id DESC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(sql)) {

            if (filtrar) {
                String patron = "%" + busqueda.trim() + "%";
                prs.setString(1, patron);
                prs.setString(2, patron);
                prs.setString(3, patron);
                prs.setString(4, patron);
            }

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    BaristaDto dto = new BaristaDto();
                    dto.setId(rs.getLong("id"));
                    dto.setNombre(rs.getString("nombre"));
                    dto.setApellido(rs.getString("apellido"));
                    dto.setCorreo(rs.getString("correo"));
                    dto.setEstado(rs.getInt("activo"));
                    dto.setCodigoEmpleado(rs.getString("codigoEmpleado"));
                    dto.setIdSucursal(rs.getLong("id_sucursal"));
                    dto.setSucursalAsignada(rs.getString("sucursal"));

                    lista.insertar(dto);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return lista;
    }

    public Lista<BaristaDto> listarTodos() {
        return listarTodos(null);
    }

    public ListaEnlazada<Pedido> listarPedidosPorSucursal(int idSucursal) {
        ListaEnlazada<Pedido> lista = new ListaEnlazada<>();

        String sql = "SELECT p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, p.fecha, p.total, p.estado, " +
                "CONCAT(c.nombre, ' ', LEFT(c.apellido, 1), '.') AS nombre_cliente, " +
                "COALESCE(GROUP_CONCAT(CONCAT(t.cantidad, 'x ', cat.nombre_product) SEPARATOR ', '), 'Sin detalle') AS resumen_productos " +
                "FROM Pedido p " +
                "INNER JOIN Cliente c ON p.id_cliente = c.id " +
                "LEFT JOIN Comprobante comp ON p.id = comp.id_pedido " +
                "LEFT JOIN Ticket t ON comp.id = t.id_comprobante " +
                "LEFT JOIN Catalogo cat ON t.id_producto = cat.id " +
                "WHERE p.id_sucursal = ? " +
                "GROUP BY p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, p.fecha, p.total, p.estado, c.nombre, c.apellido " +
                "ORDER BY p.fecha ASC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSucursal);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Pedido p = new Pedido();
                    p.setId(rs.getInt("id"));
                    p.setIdCliente(rs.getInt("id_cliente"));
                    p.setIdSucursal(rs.getInt("id_sucursal"));
                    p.setPago(rs.getString("pago"));
                    p.setIdEmpleado(rs.getInt("id_empleado"));
                    p.setFecha(rs.getTimestamp("fecha"));
                    p.setTotal(rs.getDouble("total"));
                    p.setEstado(rs.getString("estado"));
                    p.setNombreCliente(rs.getString("nombre_cliente"));
                    p.setResumenProductos(rs.getString("resumen_productos"));

                    lista.agregar(p);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public ListaEnlazada<Inventario> listarInventarioPorSucursal(int idSucursal) {
        ListaEnlazada<Inventario> lista = new ListaEnlazada<>();

        String sql = "SELECT i.id, i.id_catalogo, i.cantidad, i.id_sucursal, " +
                "cat.nombre_product, cat.categoria, cat.precio " +
                "FROM Inventario i " +
                "INNER JOIN Catalogo cat ON i.id_catalogo = cat.id " +
                "WHERE i.id_sucursal = ? AND cat.activo = TRUE " +
                "ORDER BY i.cantidad ASC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idSucursal);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Inventario inv = new Inventario();
                    inv.setId(rs.getInt("id"));
                    inv.setIdCatalogo(rs.getInt("id_catalogo"));
                    inv.setCantidad(rs.getInt("cantidad"));
                    inv.setIdSucursal(rs.getInt("id_sucursal"));
                    inv.setNombreProducto(rs.getString("nombre_product"));
                    inv.setCategoria(rs.getString("categoria"));
                    inv.setPrecio(rs.getDouble("precio"));

                    lista.agregar(inv);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public boolean actualizarEstadoPedido(int idPedido, String nuevoEstado) {
        String sql = "UPDATE Pedido SET estado = ? WHERE id = ?";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nuevoEstado);
            ps.setInt(2, idPedido);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


}