package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.util.ArrayList;

public class ProductoDao {

    //catalogo (solo vista nada de stock y demas) todos
    public List<ProductoBean> listaProductos(String categoria){
        List<ProductoBean> listP=new ArrayList<>();
        boolean filtrar = (categoria != null && !categoria.trim().isEmpty());

        String sql = filtrar
                ? "SELECT * FROM Catalogo WHERE categoria = ?"
                : "SELECT * FROM Catalogo";
        try(Connection conexion= Conexion.getConexion();
            PreparedStatement prs= conexion.prepareStatement(sql)
        ){
            if (filtrar) {
                prs.setString(1, categoria.trim());
            }
            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ProductoBean nuevo=new ProductoBean();
                    nuevo.setId(rs.getInt("id"));
                    nuevo.setNombre(rs.getString("nombre_product"));
                    nuevo.setDesc(rs.getString("descripcion"));
                    nuevo.setPrecio(rs.getFloat("precio"));
                    nuevo.setActivo(rs.getBoolean("activo"));
                    nuevo.setImg(rs.getString("url_imagen"));
                    nuevo.setCategoria(rs.getString("categoria"));

                    listP.add(nuevo);
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return listP;
    }
}
