package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

public class ProductoDao {

    public Lista<ProductoBean> listaProductos(String categoria) {
        Lista<ProductoBean> listP = new Lista<>();
        boolean filtrar = (categoria != null && !categoria.trim().isEmpty());

        String sql = filtrar
                ? "SELECT * FROM Catalogo WHERE activo = 1 AND categoria = ?"
                : "SELECT * FROM Catalogo WHERE activo = 1";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            if (filtrar) {
                prs.setString(1, categoria.trim());
            }

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    listP.insertar(mapearProducto(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return listP;
    }

    public Lista<ProductoBean> listaProductosPorSucursal(long idSucursal) {
        Lista<ProductoBean> listP = new Lista<>();
        String sql = "SELECT DISTINCT c.* " +
                "FROM Catalogo c " +
                "INNER JOIN Inventario i ON c.id = i.id_catalogo " +
                "WHERE c.activo = 1 AND i.id_sucursal = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setLong(1, idSucursal);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    listP.insertar(mapearProducto(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return listP;
    }

    private ProductoBean mapearProducto(ResultSet rs) throws SQLException {
        ProductoBean nuevo = new ProductoBean();
        nuevo.setId(rs.getInt("id"));
        nuevo.setNombre(rs.getString("nombre_product"));
        nuevo.setDesc(rs.getString("descripcion"));
        nuevo.setPrecio(rs.getFloat("precio"));
        nuevo.setActivo(rs.getBoolean("activo"));
        nuevo.setImg(rs.getString("url_imagen"));
        nuevo.setCategoria(rs.getString("categoria"));
        return nuevo;
    }
    public boolean insertarProducto(ProductoBean producto) {
        String sql = "INSERT INTO Catalogo (nombre_product, descripcion, precio, categoria, url_imagen, activo) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, producto.getNombre());
            prs.setString(2, producto.getDesc());
            prs.setFloat(3, producto.getPrecio());
            prs.setString(4, producto.getCategoria());
            prs.setString(5, producto.getImg());
            prs.setBoolean(6, producto.isActivo());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean existePorNombre(String nombre) {
        String sql = "SELECT 1 FROM Catalogo WHERE LOWER(TRIM(nombre_product)) = LOWER(TRIM(?)) LIMIT 1";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, nombre);

            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
    public ProductoBean obtenerPorId(int id) {
        String sql = "SELECT * FROM Catalogo WHERE id = ? LIMIT 1";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setInt(1, id);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    return mapearProducto(rs);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return null;
    }

    public boolean existeOtroConNombre(String nombre, int idExcluir) {
        String sql = "SELECT 1 FROM Catalogo WHERE LOWER(TRIM(nombre_product)) = LOWER(TRIM(?)) AND id <> ? LIMIT 1";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, nombre);
            prs.setInt(2, idExcluir);

            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public boolean actualizarProducto(ProductoBean producto) {
        String sql = "UPDATE Catalogo SET nombre_product = ?, descripcion = ?, precio = ?, categoria = ?, url_imagen = ?, activo = ? WHERE id = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setString(1, producto.getNombre());
            prs.setString(2, producto.getDesc());
            prs.setFloat(3, producto.getPrecio());
            prs.setString(4, producto.getCategoria());
            prs.setString(5, producto.getImg());
            prs.setBoolean(6, producto.isActivo());
            prs.setInt(7, producto.getId());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            if (e.getErrorCode() == 1062) {
                throw new IllegalArgumentException("Ya existe otro producto con ese nombre.");
            }
            throw new RuntimeException(e);
        }
    }
    public Lista<ProductoBean> listaTodosAdmin() {
        Lista<ProductoBean> listP = new Lista<>();
        String sql = "SELECT * FROM Catalogo ORDER BY activo DESC, nombre_product ASC";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql);
             ResultSet rs = prs.executeQuery()) {

            while (rs.next()) {
                listP.insertar(mapearProducto(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return listP;
    }

    public boolean cambiarEstado(int id, boolean activo) {
        String sql = "UPDATE Catalogo SET activo = ? WHERE id = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql)) {

            prs.setBoolean(1, activo);
            prs.setInt(2, id);

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}