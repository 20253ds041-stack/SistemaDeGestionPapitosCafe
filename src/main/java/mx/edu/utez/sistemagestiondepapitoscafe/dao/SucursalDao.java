package mx.edu.utez.sistemagestiondepapitoscafe.dao;

import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class SucursalDao {
    private final String sql_agregar_sucursal="INSERT INTO Sucursal (estado,municipio,calle) VALUES (?,?,?)";
    private final String sql_listar_sucursal="SELECT * FROM Sucursal";
    private final String sql_editar_sucursal="UPDATE Sucursal SET estado=?, municipio=?,calle=? WHERE id=?";
    private final String sql_buscar_porId="SELECT * FROM Sucursal WHERE id=?";

    public SucursalBean buscarPorId(long id) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_buscar_porId)) {

            prs.setLong(1, id);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    SucursalBean sucursal = new SucursalBean();
                    sucursal.setId(rs.getLong("id"));
                    sucursal.setEstado(rs.getString("estado"));
                    sucursal.setMunicipio(rs.getString("municipio"));
                    sucursal.setCalle(rs.getString("calle"));
                    return sucursal;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }

    public boolean actualizarSucursal(SucursalBean sucursal) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_editar_sucursal)) {

            prs.setString(1, sucursal.getEstado());
            prs.setString(2, sucursal.getMunicipio());
            prs.setString(3, sucursal.getCalle());
            prs.setLong(4, sucursal.getId());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
    public Lista<SucursalBean> listarSucursales(){
        Lista<SucursalBean> listaSucursales=new Lista<>();
        try(Connection conexion= Conexion.getConexion();
            PreparedStatement prs=conexion.prepareStatement(sql_listar_sucursal);
            ResultSet rs= prs.executeQuery()
        ){
            while (rs.next()) {
                SucursalBean sucursal = new SucursalBean();
                sucursal.setId(rs.getLong("id"));
                sucursal.setEstado(rs.getString("estado"));
                sucursal.setMunicipio(rs.getString("municipio"));
                sucursal.setCalle(rs.getString("calle"));
                listaSucursales.insertar(sucursal);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return listaSucursales;
    }

    public boolean registrar(SucursalBean sucursal){
        try(Connection conexion= Conexion.getConexion();
            PreparedStatement prs=conexion.prepareStatement(sql_agregar_sucursal)
        ){
            prs.setString(1,sucursal.getEstado());
            prs.setString(2,sucursal.getMunicipio());
            prs.setString(3,sucursal.getCalle());
            return prs.executeUpdate()>0;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
