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
                    ProductoBean nuevo = new ProductoBean();
                    nuevo.setId(rs.getInt("id"));
                    nuevo.setNombre(rs.getString("nombre_product"));
                    nuevo.setDesc(rs.getString("descripcion"));
                    nuevo.setPrecio(rs.getFloat("precio"));
                    nuevo.setActivo(rs.getBoolean("activo"));
                    nuevo.setImg(rs.getString("url_imagen"));
                    nuevo.setCategoria(rs.getString("categoria"));

                    listP.insertar(nuevo);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return listP;
    }
}