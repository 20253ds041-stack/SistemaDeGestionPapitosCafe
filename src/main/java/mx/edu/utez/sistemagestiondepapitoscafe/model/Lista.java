package mx.edu.utez.sistemagestiondepapitoscafe.model;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import java.util.Iterator;
import java.util.NoSuchElementException;

public class Lista implements Iterable<ProductoBean> {
    private NodoListaProducto inicio;

    public Lista() {
        this.inicio = null;
    }

    public void insertar(ProductoBean dato) {
        NodoListaProducto nuevo = new NodoListaProducto(dato);

        if (isEmpty()) {
            inicio = nuevo;
            return;
        }

        NodoListaProducto actual = inicio;
        while (actual.getSiguiente() != null) {
            actual = actual.getSiguiente();
        }
        actual.setSiguiente(nuevo);
    }

    public boolean isEmpty() {
        return inicio == null;
    }

    public NodoListaProducto getInicio() {
        return inicio;
    }

    public Iterator<ProductoBean> getIterator() {
        return iterator();
    }

    @Override
    public Iterator<ProductoBean> iterator() {
        return new IteradorLista(inicio);
    }

    public static class IteradorLista implements Iterator<ProductoBean> {
        private NodoListaProducto actual;

        public IteradorLista(NodoListaProducto inicio) {
            this.actual = inicio;
        }

        @Override
        public boolean hasNext() {
            return actual != null;
        }

        @Override
        public ProductoBean next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            ProductoBean dato = actual.getProduct();
            actual = actual.getSiguiente();
            return dato;
        }
    }
}