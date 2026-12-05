package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.Cola;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Pila;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ItemPedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class PedidoDao {

    public Pila<Pedido> obtenerHistorialPorUsuario(long idUsuario) {
        Pila<Pedido> historial = new Pila<>();

        String sql = "SELECT p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, " +
                "       p.fecha, p.total, p.estado, " +
                "       CONCAT(s.municipio, ' - ', s.calle) AS nombre_sucursal, " +
                "       COALESCE(GROUP_CONCAT(CONCAT(t.cantidad, 'x ', cat.nombre_product) SEPARATOR ', '), 'Sin detalle de productos') AS resumen_productos " +
                "FROM Pedido p " +
                "INNER JOIN Cliente cl ON p.id_cliente = cl.id " +
                "INNER JOIN Sucursal s ON p.id_sucursal = s.id " +
                "LEFT JOIN Comprobante c ON c.id_pedido = p.id " +
                "LEFT JOIN Ticket t ON t.id_comprobante = c.id " +
                "LEFT JOIN Catalogo cat ON t.id_producto = cat.id " +
                "WHERE cl.id_usuario = ? " +
                "GROUP BY p.id, p.id_cliente, p.id_sucursal, p.pago, p.id_empleado, " +
                "         p.fecha, p.total, p.estado, s.municipio, s.calle " +
                "ORDER BY p.fecha ASC";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Pedido pedido = new Pedido();
                    pedido.setId(rs.getInt("id"));
                    pedido.setIdCliente(rs.getInt("id_cliente"));
                    pedido.setIdSucursal(rs.getInt("id_sucursal"));
                    pedido.setPago(rs.getString("pago"));
                    pedido.setIdEmpleado(rs.getInt("id_empleado"));
                    pedido.setFecha(rs.getTimestamp("fecha"));
                    pedido.setTotal(rs.getDouble("total"));
                    pedido.setEstado(rs.getString("estado"));
                    pedido.setNombreSucursal(rs.getString("nombre_sucursal"));
                    pedido.setResumenProductos(rs.getString("resumen_productos"));

                    historial.apilar(pedido);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error al obtener historial de pedidos: " + e.getMessage());
            e.printStackTrace();
        }

        return historial;
    }

    public boolean registrarPedido(UsuarioBean usuario, long idSucursal, String metodoPago, double total, Cola<ItemPedido> colaItems) {
        Connection con = null;
        try {
            con = Conexion.getConexion();
            con.setAutoCommit(false);

            // 1. Buscar o crear el registro en Cliente vinculado al usuario
            int idCliente = -1;
            String sqlBuscarCliente = "SELECT id FROM Cliente WHERE id_usuario = ? LIMIT 1";
            try (PreparedStatement ps = con.prepareStatement(sqlBuscarCliente)) {
                ps.setLong(1, usuario.getId());
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        idCliente = rs.getInt("id");
                    }
                }
            }

            if (idCliente == -1) {
                String sqlCrearCliente = "INSERT INTO Cliente (id_usuario, nombre, apellido) VALUES (?, ?, ?)";
                try (PreparedStatement ps = con.prepareStatement(sqlCrearCliente, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setLong(1, usuario.getId());
                    ps.setString(2, usuario.getNombre() != null ? usuario.getNombre() : "Cliente");
                    ps.setString(3, usuario.getApellidos() != null ? usuario.getApellidos() : "");
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) {
                            idCliente = rs.getInt(1);
                        }
                    }
                }
            }

            // 2. Insertar en Pedido
            int idPedido = -1;
            String sqlPedido = "INSERT INTO Pedido (id_cliente, id_sucursal, pago, total, estado, tiempo_estimado) " +
                    "VALUES (?, ?, ?, ?, 'PENDIENTE', 10)";
            try (PreparedStatement ps = con.prepareStatement(sqlPedido, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, idCliente);
                ps.setLong(2, idSucursal);
                ps.setString(3, (metodoPago != null && !metodoPago.trim().isEmpty()) ? metodoPago : "Efectivo");
                ps.setDouble(4, total);
                ps.executeUpdate();
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        idPedido = rs.getInt(1);
                    }
                }
            }

            // 3. Insertar en Comprobante con total_pagado y folio único
            int idComprobante = -1;
            String folioUnico = "FOL-" + idPedido + "-" + System.currentTimeMillis();
            String sqlComprobante = "INSERT INTO Comprobante (id_pedido, total_pagado, folio) VALUES (?, ?, ?)";
            try (PreparedStatement ps = con.prepareStatement(sqlComprobante, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, idPedido);
                ps.setDouble(2, total);
                ps.setString(3, folioUnico);
                ps.executeUpdate();
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        idComprobante = rs.getInt(1);
                    }
                }
            }

            // 4. Desencolar cada ItemPedido en orden FIFO para insertar Ticket y descontar Inventario
            String sqlTicket = "INSERT INTO Ticket (id_comprobante, id_producto, cantidad, precio_unitario) VALUES (?, ?, ?, ?)";
            String sqlDescontarInv = "UPDATE Inventario SET cantidad = cantidad - ? WHERE id_catalogo = ? AND id_sucursal = ? AND cantidad >= ?";

            try (PreparedStatement psTicket = con.prepareStatement(sqlTicket);
                 PreparedStatement psInv = con.prepareStatement(sqlDescontarInv)) {

                while (!colaItems.isVacia()) {
                    ItemPedido item = colaItems.desencolar();

                    psTicket.setInt(1, idComprobante);
                    psTicket.setInt(2, item.getIdProducto());
                    psTicket.setInt(3, item.getCantidad());
                    psTicket.setDouble(4, item.getPrecioUnitario());
                    psTicket.addBatch();

                    psInv.setInt(1, item.getCantidad());
                    psInv.setInt(2, item.getIdProducto());
                    psInv.setLong(3, idSucursal);
                    psInv.setInt(4, item.getCantidad());
                    psInv.addBatch();
                }

                psTicket.executeBatch();
                psInv.executeBatch();
            }

            con.commit();
            return true;

        } catch (Exception e) {
            if (con != null) {
                try { con.rollback(); } catch (SQLException ignored) {}
            }
            System.out.println("Error al registrar pedido: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException ignored) {}
            }
        }
    }

    public boolean insertarProducto(ProductoBean producto) {
        String sql = "INSERT INTO Catalogo (nombre_product, descripcion, precio, activo, url_imagen, categoria) " +
                "VALUES (?, ?, ?, 1, ?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, producto.getNombre());
            prs.setString(2, producto.getDesc());
            prs.setFloat(3, producto.getPrecio());
            prs.setString(4, (producto.getImg() != null && !producto.getImg().trim().isEmpty())
                    ? producto.getImg().trim()
                    : "imgStaticas/icedCaramel.png");
            prs.setString(5, producto.getCategoria());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}