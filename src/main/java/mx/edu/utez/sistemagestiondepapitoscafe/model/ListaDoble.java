package mx.edu.utez.sistemagestiondepapitoscafe.model;

import java.util.Iterator;
import java.util.NoSuchElementException;

public class ListaDoble<T> implements Iterable<T> {
    private NodoDoble<T> cabeza;
    private NodoDoble<T> cola;
    private int tamano;

    public ListaDoble() {
        this.cabeza = null;
        this.cola = null;
        this.tamano = 0;
    }

    public void insertar(T dato) {
        NodoDoble<T> nuevo = new NodoDoble<>(dato);
        if (isVacia()) {
            cabeza = nuevo;
            cola = nuevo;
        } else {
            cola.setSiguiente(nuevo);
            nuevo.setAnterior(cola);
            cola = nuevo;
        }
        tamano++;
    }

    // Recorre desde cabeza o desde cola según la mitad más cercana
    private NodoDoble<T> obtenerNodo(int indice) {
        if (indice < 0 || indice >= tamano) {
            return null;
        }
        NodoDoble<T> actual;
        if (indice < tamano / 2) {
            actual = cabeza;
            for (int i = 0; i < indice; i++) {
                actual = actual.getSiguiente();
            }
        } else {
            actual = cola;
            for (int i = tamano - 1; i > indice; i--) {
                actual = actual.getAnterior();
            }
        }
        return actual;
    }

    public T obtener(int indice) {
        NodoDoble<T> nodo = obtenerNodo(indice);
        return (nodo != null) ? nodo.getDato() : null;
    }

    public void reemplazar(int indice, T dato) {
        NodoDoble<T> nodo = obtenerNodo(indice);
        if (nodo != null) {
            nodo.setDato(dato);
        }
    }

    public int getTamano() {
        return tamano;
    }

    public boolean isVacia() {
        return cabeza == null;
    }

    public Iterator<T> getIterator() {
        return iterator();
    }

    @Override
    public Iterator<T> iterator() {
        return new Iterator<T>() {
            private NodoDoble<T> actual = cabeza;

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
        };
    }
}