package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.SucursalDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.SucursalBean;

public class SucursalService {
    SucursalDao dao= new SucursalDao();
    public Lista<SucursalBean> listarSucursales(){
        return dao.listarSucursales();
    }
}
