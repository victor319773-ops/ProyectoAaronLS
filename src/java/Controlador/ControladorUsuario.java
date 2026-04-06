/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controlador;

import Modelo.Usuario;
import Modelo.UsuarioDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 *
 * @author victo
 */
@WebServlet(name = "ControladorUsuario", urlPatterns = {"/ControladorUsuario"})
public class ControladorUsuario extends HttpServlet {

    UsuarioDAO dao = new UsuarioDAO();
    Usuario u = new Usuario();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");

        if (accion.equalsIgnoreCase("Ingresar")) {
            String mat = request.getParameter("txtmatricula");
            String pass = request.getParameter("txtpass");
            
            u = dao.validar(mat, pass);
            
            if (u.getMatricula() != null) {
                // Si el usuario existe, creamos una sesión y vamos al Home
                HttpSession sesion = request.getSession();
                sesion.setAttribute("usuario", u);
                response.sendRedirect("Principal.jsp");
            } else {
                // Si no existe, lo regresamos al login
                response.sendRedirect("index.jsp");
            }
        }
    }
}