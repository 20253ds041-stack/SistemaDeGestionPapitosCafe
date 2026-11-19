package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.ProductoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ProductoBean;

import java.util.ArrayList;
import java.util.List;

public class ProductoService {

    public List<ProductoBean> listP(String categoria){
        ProductoDao dao=new ProductoDao();
        List<ProductoBean> respuesta=dao.listaProductos(categoria);
        if (respuesta==null){
            return new ArrayList<>();
        }
        return respuesta;
    }


}
