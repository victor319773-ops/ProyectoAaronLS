/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author victo
 */


import Conf.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import Modelo.Usuario;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public Usuario validar(String matricula, String password) {
    Usuario user = new Usuario();
    // 1. Cambié 'usuarios' por 'usuario' (singular) y pusimos PASSWORD en mayúsculas
    String sql = "SELECT * FROM usuario WHERE matricula=? AND PASSWORD=?"; 
    try {
        con = cn.getConnection();
        ps = con.prepareStatement(sql);
        ps.setString(1, matricula);
        ps.setString(2, password);
        rs = ps.executeQuery();
        while (rs.next()) {
            // 2. Cambié "id" por "idUsuario"
            user.setId(rs.getInt("idUsuario")); 
            user.setMatricula(rs.getString("matricula"));
            user.setPassword(rs.getString("PASSWORD"));
            // Opcional: si tu modelo Usuario tiene nombre, puedes traerlo también
            // user.setNombre(rs.getString("nombre"));
        }
    } catch (Exception e) {
        System.err.println("Error en DAO: " + e);
    }
    return user;
}
    
    public List<Usuario> listar() {
    List<Usuario> lista = new ArrayList<>();
    String sql = "SELECT * FROM usuario"; // IMPORTANTE: En singular como en tu DB
    try {
        con = cn.getConnection();
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
        while (rs.next()) {
            Usuario u = new Usuario();
            u.setId(rs.getInt("idUsuario")); // Nombre exacto de tu columna
            u.setMatricula(rs.getString("matricula"));
            u.setPassword(rs.getString("PASSWORD")); // Mayúsculas como en tu DB
            lista.add(u);
        }
    } catch (Exception e) {
        System.err.println("Error al listar: " + e);
    }
    return lista;
}
}
