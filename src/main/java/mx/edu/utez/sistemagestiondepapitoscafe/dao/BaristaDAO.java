package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BaristaDAO {

    public ListaEnlazada<Pedido> listarPedidosPorSucursal(int idSucursal) {
        ListaEnlazada<Pedido> lista = new ListaEnlazada<>();

        String sql = "SELECT p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, p.fecha, p.total, p.estado, " +
                "COALESCE(CONCAT(u.nombre, ' ', LEFT(COALESCE(u.apellidos, ''), 1), '.'), 'Cliente') AS nombre_cliente, " +
                "COALESCE(GROUP_CONCAT(CONCAT(t.cantidad, 'x ', cat.nombre_product) SEPARATOR ', '), 'Sin detalle') AS resumen_productos " +
                "FROM Pedido p " +
                "LEFT JOIN Cliente c ON p.id_cliente = c.id " +
                "LEFT JOIN Usuario u ON c.id_usuario = u.id " +
                "LEFT JOIN Comprobante comp ON p.id = comp.id_pedido " +
                "LEFT JOIN Ticket t ON comp.id = t.id_comprobante " +
                "LEFT JOIN Catalogo cat ON t.id_producto = cat.id " +
                "WHERE p.id_sucursal = ? " +
                "GROUP BY p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, p.fecha, p.total, p.estado, u.nombre, u.apellidos " +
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

    public boolean agregarExistenciasSucursal(int idCatalogo, int idSucursal, int cantidad) {
        if (cantidad <= 0) {
            return false;
        }

        String sqlBuscar = "SELECT id FROM Inventario WHERE id_catalogo = ? AND id_sucursal = ? LIMIT 1";
        String sqlActualizar = "UPDATE Inventario SET cantidad = cantidad + ? WHERE id = ?";
        String sqlInsertar = "INSERT INTO Inventario (id_catalogo, cantidad, id_sucursal) VALUES (?, ?, ?)";

        try (Connection con = Conexion.getConexion()) {
            int idInventarioExistente = -1;

            try (PreparedStatement psBuscar = con.prepareStatement(sqlBuscar)) {
                psBuscar.setInt(1, idCatalogo);
                psBuscar.setInt(2, idSucursal);
                try (ResultSet rs = psBuscar.executeQuery()) {
                    if (rs.next()) {
                        idInventarioExistente = rs.getInt("id");
                    }
                }
            }

            if (idInventarioExistente != -1) {
                try (PreparedStatement psUpd = con.prepareStatement(sqlActualizar)) {
                    psUpd.setInt(1, cantidad);
                    psUpd.setInt(2, idInventarioExistente);
                    return psUpd.executeUpdate() > 0;
                }
            } else {
                try (PreparedStatement psIns = con.prepareStatement(sqlInsertar)) {
                    psIns.setInt(1, idCatalogo);
                    psIns.setInt(2, cantidad);
                    psIns.setInt(3, idSucursal);
                    return psIns.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}