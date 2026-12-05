package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.PedidoDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Cola;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Pila;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.ItemPedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;

public class PedidoService {

    private final PedidoDao pedidoDao = new PedidoDao();

    public Pila<Pedido> obtenerHistorialCliente(long idUsuario) {
        if (idUsuario <= 0) {
            return new Pila<>();
        }
        return pedidoDao.obtenerHistorialPorUsuario(idUsuario);
    }

    public boolean crearPedido(UsuarioBean usuario, long idSucursal, String metodoPago, double total, String itemsData) {
        if (usuario == null || usuario.getId() == null || itemsData == null || itemsData.trim().isEmpty() || total <= 0) {
            return false;
        }

        Cola<ItemPedido> colaItems = new Cola<>();
        String[] filas = itemsData.split(";");

        for (String fila : filas) {
            if (fila == null || fila.trim().isEmpty()) {
                continue;
            }
            String[] partes = fila.split(":");
            if (partes.length == 3) {
                int idProducto = Integer.parseInt(partes[0]);
                int cantidad = Integer.parseInt(partes[1]);
                double precioUnitario = Double.parseDouble(partes[2]);
                colaItems.encolar(new ItemPedido(idProducto, cantidad, precioUnitario));
            }
        }

        if (colaItems.isVacia()) {
            return false;
        }

        return pedidoDao.registrarPedido(usuario, idSucursal, metodoPago, total, colaItems);
    }
}