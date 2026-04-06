/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Conf;
import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author victo
 */
public class Conexion {
    Connection con;
    
    public Connection getConnection() {
        try {
            // El driver para conectar Java con MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Cambia 'bdjavaweb' si le pusiste otro nombre a tu base de datos
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bdjavaweb", "root", "");
        } catch (Exception e) {
            System.err.println("Error de conexión: " + e);
        }
        return con;
    }
}
