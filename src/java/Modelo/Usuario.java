/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author victo
 */
public class Usuario {
    int id;
    String matricula;
    String password;

    public Usuario() {
    }

    public Usuario(int id, String matricula, String password) {
        this.id = id;
        this.matricula = matricula;
        this.password = password;
    }

    // Getters y Setters (Importante para que el sistema lea los datos)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getMatricula() { return matricula; }
    public void setMatricula(String matricula) { this.matricula = matricula; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
