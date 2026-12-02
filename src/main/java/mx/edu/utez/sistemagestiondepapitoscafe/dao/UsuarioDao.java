package mx.edu.utez.sistemagestiondepapitoscafe.dao;

public class UsuarioDao {
    private final String sql_verificarUsuario = "SELECT * FROM usuario WHERE correo = ? AND contrasena = SHA2(?, 256)";

    private final String sql_insertarUsuario="INSERT INTO usuario (correo,contrasena,rol,activo) VALUES(?,?,?,1)";

}
