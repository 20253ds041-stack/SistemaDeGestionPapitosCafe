package mx.edu.utez.sistemagestiondepapitoscafe.model;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;

public class NodoListaProducto {
    private ProductoBean product;
    private NodoListaProducto siguiente;

    public NodoListaProducto(ProductoBean dato){
        product=dato;
        siguiente=null;
    }
    public ProductoBean getProduct() {
        return product;
    }

    public void setProduct(ProductoBean product) {
        this.product = product;
    }

    public NodoListaProducto getSiguiente() {
        return siguiente;
    }

    public void setSiguiente(NodoListaProducto siguiente) {
        this.siguiente = siguiente;
    }

}
