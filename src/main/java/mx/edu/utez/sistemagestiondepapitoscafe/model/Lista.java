package mx.edu.utez.sistemagestiondepapitoscafe.model;

import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import java.util.Iterator;
import java.util.NoSuchElementException;

public class Lista<T> implements Iterable<T> {
    private Nodo<T> inicio;

    public Lista() {
        this.inicio = null;
    }

    public void insertar(T dato) {
        Nodo<T> nuevo = new Nodo<>(dato);

        if (isEmpty()) {
            inicio = nuevo;
            return;
        }

        Nodo<T> actual = inicio;
        while (actual.getSiguiente() != null) {
            actual = actual.getSiguiente();
        }
        actual.setSiguiente(nuevo);
    }

    public boolean isEmpty() {
        return inicio == null;
    }

    public Nodo<T> getInicio() {
        return inicio;
    }

    // Mantiene compatibilidad con tu JSP (${listp.iterator})
    public Iterator<T> getIterator() {
        return iterator();
    }

    @Override
    public Iterator<T> iterator() {
        return new IteradorLista<>(inicio);
    }

    public static class IteradorLista<T> implements Iterator<T> {
        private Nodo<T> actual;

        public IteradorLista(Nodo<T> inicio) {
            this.actual = inicio;
        }

        @Override
        public boolean hasNext() {
            return actual != null;
        }

        @Override
        public T next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            T dato = actual.getDato();
            actual = actual.getSiguiente();
            return dato;
        }
    }
}