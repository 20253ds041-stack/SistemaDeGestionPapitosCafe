package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.ProductoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;

public class ProductoService {

    private final ProductoDao dao = new ProductoDao();

    public Lista<ProductoBean> listP(String categoria) {
        Lista<ProductoBean> respuesta = dao.listaProductos(categoria);
        return (respuesta != null) ? respuesta : new Lista<>();
    }

}
