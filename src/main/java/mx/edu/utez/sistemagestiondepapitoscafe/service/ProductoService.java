package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.ProductoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaDoble;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ProductoBean;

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

    public boolean registrarProducto(String nombre, String descripcion, float precio, String categoria, String urlImagen) {
        if (nombre == null || nombre.trim().isEmpty() || precio <= 0) {
            return false;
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

}