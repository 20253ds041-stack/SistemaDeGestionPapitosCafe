package mx.edu.utez.sistemagestiondepapitoscafe.service;

import mx.edu.utez.sistemagestiondepapitoscafe.dao.UsuarioDao;
import mx.edu.utez.sistemagestiondepapitoscafe.model.beans.UsuarioBean;

public class UsuarioService {
    private static UsuarioDao dao=new UsuarioDao();

    public UsuarioBean verificarUsuario(String correo, String contrasena){
        if(correo==null || correo.trim().isBlank()){
            throw new IllegalArgumentException("Debe escribir su correo para poder ingresar");
        }
        if (contrasena==null|| contrasena.trim().isBlank()){
            throw  new IllegalArgumentException("Debe ingresar la contrasena");
        }
        UsuarioBean resultado = dao.verificarUsuario(correo.trim(), contrasena.trim());

        if (resultado == null) {
            throw new IllegalArgumentException("Correo o contraseña incorrectos, o cuenta desactivada");
        }

        return resultado;
    }


}
