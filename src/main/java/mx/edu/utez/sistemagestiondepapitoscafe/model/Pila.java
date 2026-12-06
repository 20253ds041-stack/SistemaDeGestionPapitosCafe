package mx.edu.utez.sistemagestiondepapitoscafe.model;

import java.util.Iterator;
import java.util.NoSuchElementException;

public class Pila<T> implements Iterable<T> {
    private Nodo<T> tope;

    public boolean isVacia() {
        return tope == null;
    }

    public Iterator<T> getIterator() {
        return iterator();
    }

    public Pila() {
        this.tope = null;
    }

    // Push: inserta el elemento en la cima de la pila
    public void apilar(T dato) {
        Nodo<T> nuevo = new Nodo<>(dato);
        nuevo.setSiguiente(tope);
        tope = nuevo;
    }

    // Pop: extrae y devuelve el elemento de la cima
    public T desapilar() {
        if (estaVacia()) {
            return null;
        }
        T dato = tope.getDato();
        tope = tope.getSiguiente();
        return dato;
    }

    // Peek: consulta el elemento de la cima sin sacarlo
    public T verTope() {
        return estaVacia() ? null : tope.getDato();
    }

    public boolean estaVacia() {
        return tope == null;
    }

    public boolean isEmpty() {
        return estaVacia();
    }

    @Override
    public Iterator<T> iterator() {
        return new Iterator<T>() {
            private Nodo<T> actual = tope;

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