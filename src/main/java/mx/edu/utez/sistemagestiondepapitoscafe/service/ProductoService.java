package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.ProductoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaDoble;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;
import mx.edu.utez.sistemagestiondepapitoscafe.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ProductoService {

    private final ProductoDao dao = new ProductoDao();

    public Lista<ProductoBean> listP(String categoria) {
        Lista<ProductoBean> respuesta = dao.listaProductos(categoria);
        return (respuesta != null) ? respuesta : new Lista<>();
    }

    public Lista<ProductoBean> listarPorSucursal(long idSucursal) {
        Lista<ProductoBean> respuesta = dao.listaProductosPorSucursal(idSucursal);
        return (respuesta != null) ? respuesta : new Lista<>();
    }

    private String normalizar(String texto) {
        if (texto == null) {
            return "";
        }
        String s = texto.trim().toLowerCase();
        s = s.replace('´', '\'')
                .replace('’', '\'')
                .replace('‘', '\'')
                .replace('`', '\'')
                .replace('á', 'a')
                .replace('é', 'e')
                .replace('í', 'i')
                .replace('ó', 'o')
                .replace('ú', 'u')
                .replace('ü', 'u');
        return s;
    }

    public Lista<ProductoBean> buscarBinaria(Lista<ProductoBean> productos, String texto) {
        if (productos == null || texto == null || texto.trim().isEmpty()) {
            return (productos != null) ? productos : new Lista<>();
        }

        String objetivo = normalizar(texto);

        // 1. Pasar de Lista<ProductoBean> (simple) a ListaDoble<ProductoBean>
        ListaDoble<ProductoBean> listaDoble = new ListaDoble<>();
        var it = productos.getIterator();
        while (it.hasNext()) {
            listaDoble.insertar(it.next());
        }

        int n = listaDoble.getTamano();
        if (n == 0) {
            return new Lista<>();
        }

        // 2. Ordenar la ListaDoble alfabéticamente por nombre normalizado
        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - i - 1; j++) {
                ProductoBean prodA = listaDoble.obtener(j);
                ProductoBean prodB = listaDoble.obtener(j + 1);
                String nomA = normalizar(prodA.getNombre());
                String nomB = normalizar(prodB.getNombre());

                if (nomA.compareTo(nomB) > 0) {
                    listaDoble.reemplazar(j, prodB);
                    listaDoble.reemplazar(j + 1, prodA);
                }
            }
        }

        // 3. Búsqueda binaria sobre la ListaDoble
        int inicio = 0;
        int fin = n - 1;
        int encontrado = -1;

        while (inicio <= fin) {
            int medio = inicio + (fin - inicio) / 2;
            ProductoBean prodMedio = listaDoble.obtener(medio);
            String nombreMedio = normalizar(prodMedio.getNombre());

            if (nombreMedio.startsWith(objetivo)) {
                encontrado = medio;
                break;
            } else if (nombreMedio.compareTo(objetivo) < 0) {
                inicio = medio + 1;
            } else {
                fin = medio - 1;
            }
        }

        Lista<ProductoBean> resultados = new Lista<>();
        if (encontrado == -1) {
            return resultados;
        }

        // 4. Expandir hacia izquierda y derecha si varios productos empiezan igual
        int izq = encontrado;
        while (izq > 0) {
            ProductoBean anterior = listaDoble.obtener(izq - 1);
            if (normalizar(anterior.getNombre()).startsWith(objetivo)) {
                izq--;
            } else {
                break;
            }
        }

        int der = encontrado;
        while (der < n - 1) {
            ProductoBean siguiente = listaDoble.obtener(der + 1);
            if (normalizar(siguiente.getNombre()).startsWith(objetivo)) {
                der++;
            } else {
                break;
            }
        }

        for (int k = izq; k <= der; k++) {
            resultados.insertar(listaDoble.obtener(k));
        }

        return resultados;
    }

    public boolean existeProductoConNombre(String nombre) {
        if (nombre == null || nombre.trim().isEmpty()) {
            return false;
        }
        // 1. Validación directa en BD (mayúsculas/minúsculas)
        if (dao.existePorNombre(nombre)) {
            return true;
        }
        // 2. Validación normalizada (acentos y apóstrofes) sobre el catálogo activo
        String objetivo = normalizar(nombre);
        Lista<ProductoBean> todos = dao.listaProductos(null);
        if (todos != null) {
            var it = todos.getIterator();
            while (it.hasNext()) {
                ProductoBean prod = it.next();
                if (normalizar(prod.getNombre()).equals(objetivo)) {
                    return true;
                }
            }
        }
        return false;
    }

    public boolean registrarProducto(String nombre, String descripcion, float precio, String categoria, String urlImagen) {
        if (nombre == null || nombre.trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre del producto es obligatorio.");
        }
        if (precio <= 0) {
            throw new IllegalArgumentException("El precio debe ser mayor a $0.00.");
        }
        if (existeProductoConNombre(nombre)) {
            throw new IllegalArgumentException("Ya existe un producto registrado con el nombre \"" + nombre.trim() + "\".");
        }

        ProductoBean nuevo = new ProductoBean();
        nuevo.setNombre(nombre.trim());
        nuevo.setDesc(descripcion != null ? descripcion.trim() : "");
        nuevo.setPrecio(precio);
        nuevo.setCategoria((categoria != null && !categoria.trim().isEmpty()) ? categoria.trim() : "Café");
        nuevo.setImg(urlImagen);
        nuevo.setActivo(true);

        return dao.insertarProducto(nuevo);
    }
    public Lista<ProductoBean> listarTodosAdmin() {
        Lista<ProductoBean> respuesta = dao.listaTodosAdmin();
        return (respuesta != null) ? respuesta : new Lista<>();
    }

    public boolean activarProducto(int id) {
        ProductoBean producto = dao.obtenerPorId(id);
        if (producto == null) {
            throw new IllegalArgumentException("El producto no existe.");
        }
        producto.activar();
        return dao.cambiarEstado(id, producto.isActivo());
    }
    public ProductoBean obtenerPorId(int id) {
        return dao.obtenerPorId(id);
    }

    public boolean actualizarProducto(int id, String nombre, String descripcion, float precio, String categoria, String urlImagen) {
        ProductoBean actual = dao.obtenerPorId(id);
        if (actual == null) {
            throw new IllegalArgumentException("El producto no existe.");
        }
        if (nombre != null && dao.existeOtroConNombre(nombre, id)) {
            throw new IllegalArgumentException("Ya existe otro producto con el nombre \"" + nombre.trim() + "\".");
        }

        actual.setNombre(nombre);
        actual.setDesc(descripcion);
        actual.setPrecio(precio);
        actual.setCategoria(categoria);
        if (urlImagen != null && !urlImagen.trim().isEmpty()) {
            actual.setImg(urlImagen);
        }

        return dao.actualizarProducto(actual);
    }

    public boolean desactivarProducto(int id) {
        ProductoBean producto = dao.obtenerPorId(id);
        if (producto == null) {
            throw new IllegalArgumentException("El producto no existe.");
        }
        producto.desactivar();
        return dao.cambiarEstado(id, producto.isActivo());
    }

}