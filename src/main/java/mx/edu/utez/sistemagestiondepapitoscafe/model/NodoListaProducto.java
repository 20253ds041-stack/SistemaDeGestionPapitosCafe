package mx.edu.utez.sistemagestiondepapitoscafe.model;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;

public class NodoListaProducto<T>{
    private T dato;
    private NodoListaProducto<T> siguiente;

    public NodoListaProducto(T dato) {
        this.dato = dato;
        this.siguiente = null;
    }

    public T getDato() {
        return dato;
    }

    public void setDato(T dato) {
        this.dato = dato;
    }

    public NodoListaProducto<T> getSiguiente() {
        return siguiente;
    }

    public void setSiguiente(NodoListaProducto<T> siguiente) {
        this.siguiente = siguiente;
    }
}
