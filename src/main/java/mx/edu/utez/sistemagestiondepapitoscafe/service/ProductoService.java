package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.ProductoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;

public class ProductoService {

    public Lista listP(String categoria){
        ProductoDao dao=new ProductoDao();
        Lista respuesta=dao.listaProductos(categoria);
        if (respuesta==null){
            return respuesta;
        }
        return respuesta;
    }


}
