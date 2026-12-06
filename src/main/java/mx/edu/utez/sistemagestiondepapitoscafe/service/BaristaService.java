package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.BaristaDAO;
import mx.edu.utez.sistemagestiondepapitoscafe.model.Lista;
import mx.edu.utez.sistemagestiondepapitoscafe.model.ListaEnlazada;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.BaristaDto;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Inventario;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.Pedido;
import mx.edu.utez.sistemagestiondepapitoscafe.service.BaristaService;

public class BaristaService {

    private final BaristaDAO baristaDAO = new BaristaDAO();

    public ListaEnlazada<Pedido> obtenerPedidosSucursal(int idSucursal) {
        return baristaDAO.listarPedidosPorSucursal(idSucursal);
    }
    public Lista<BaristaDto> listarBaristas(String busqueda) {
        return baristaDAO.listarTodos(busqueda);
    }

    public boolean agregarExistenciasSucursal(int idCatalogo, int idSucursal, int cantidad) {
        if (idCatalogo <= 0 || idSucursal <= 0 || cantidad <= 0) {
            return false;
        }
        return baristaDAO.agregarExistenciasSucursal(idCatalogo, idSucursal, cantidad);
    }

    public ListaEnlazada<Inventario> obtenerInventarioSucursal(int idSucursal) {
        return baristaDAO.listarInventarioPorSucursal(idSucursal);
    }

    public boolean actualizarEstadoPedido(int idPedido, String nuevoEstado) {
        if (idPedido <= 0 || nuevoEstado == null) {
            return false;
        }

        switch (nuevoEstado) {
            case "PENDIENTE":
            case "EN_PREPARACION":
            case "LISTA":
            case "COMPLETADA":
                return baristaDAO.actualizarEstadoPedido(idPedido, nuevoEstado);
            default:
                return false;
        }
    }
}
