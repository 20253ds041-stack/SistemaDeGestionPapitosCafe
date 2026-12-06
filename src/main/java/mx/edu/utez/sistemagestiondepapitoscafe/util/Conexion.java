package mx.edu.utez.sistemagestiondepapitoscafe.util;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class Conexion {

    public static Connection getConexion() {
        Connection conexion = null;
        Properties props = new Properties();

        try {
            // 1. Leer credenciales de application.properties
            try (InputStream input = Conexion.class.getClassLoader().getResourceAsStream("application.properties")) {
                if (input == null) {
                    System.out.println("Error: No se encontró application.properties");
                    return null;
                }
                props.load(input);
            }

            // 2. Cargar el Driver de MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 3. Abrir la conexión con Railway
            conexion = DriverManager.getConnection(
                    props.getProperty("db.url"),
                    props.getProperty("db.user"),
                    props.getProperty("db.password")
            );

        } catch (Exception e) {
            System.out.println("Error crítico en la conexión con Railway: " + e.getMessage());
            e.printStackTrace();
        }

        return conexion;
    }
}
