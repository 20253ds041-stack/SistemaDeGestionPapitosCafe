package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.SucursalDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;

public class SucursalService {
    SucursalDao dao= new SucursalDao();
    public Lista<SucursalBean> listarSucursales(){
        return dao.listarSucursales();
    }

    public boolean registrar(SucursalBean sucursal){
        if(sucursal==null){
            throw new IllegalArgumentException("No se ha podido registrar sucursal");
        }
        if(sucursal.getCalle()==null||sucursal.getCalle().trim().isBlank()){
            throw new IllegalArgumentException("Debe colocar la calle de la sucursal");
        }
        if (sucursal.getEstado()==null|| sucursal.getEstado().trim().isBlank()){
            throw new IllegalArgumentException("Debe colocar el estado de la sucursal");

        }
        if (sucursal.getMunicipio()==null || sucursal.getMunicipio().trim().isBlank()){
            throw new IllegalArgumentException("Debe colocar el Municipio de la sucursal");
        }
        return dao.registrar(sucursal);
    }
}
