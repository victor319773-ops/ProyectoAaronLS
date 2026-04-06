<%-- 
    Document   : Principal
    Created on : 21 mar. 2026, 14:08:59
    Author     : victo
--%>


<%@page import="java.util.List"%>
<%@page import="Modelo.Usuario"%>
<%@page import="Modelo.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.UsuarioDAO"%>
<%@page import="Modelo.Usuario"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Panel de Control - TUVCH</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center mb-4">LISTA OFICIAL DE USUARIOS DE SISTEMA</h2>
            
            <table class="table table-bordered text-center">
                <thead class="thead-light">
                    <tr>
                        <th>ID</th>
                        <th>Usuario (Matrícula)</th>
                        <th>Password</th>
                        <th>Operaciones</th>
                        <th>Operaciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        // Instanciamos el DAO para traer los datos
                        UsuarioDAO dao = new UsuarioDAO();
                        List<Usuario> lista = dao.listar(); // Necesitamos crear este método en el DAO
                        for (Usuario user : lista) {
                    %>
                    <tr>
                        <td><%= user.getId() %></td>
                        <td><%= user.getMatricula() %></td>
                        <td><%= user.getPassword() %></td>
                        <td>
                            <a href="#" class="btn btn-primary btn-sm">Eliminar</a>
                        </td>
                        <td>
                            <a href="#" class="btn btn-info btn-sm text-white">Editar</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div class="text-center mt-3">
                <p><strong>Fecha y hora del sistema:</strong> <%= new java.util.Date() %></p>
            </div>
        </div>
    </body>
</html>
<footer id="footer" style="background-color: #15161D; color: #B9BABC; padding-top: 50px; padding-bottom: 30px; margin-top: 50px;">
    <div class="container">
        <div class="row">
            <div class="col-md-4 col-xs-6">
                <div class="footer">
                    <h3 class="footer-title" style="color: white; text-transform: uppercase; margin-bottom: 30px;">Contáctanos</h3>
                    <ul class="footer-links" style="list-style: none; padding: 0;">
                        <li><i class="fa fa-map-marker" style="color: #D10024;"></i> Av. Tezozómoc s/n, Valle de Chalco.</li>
                        <li><i class="fa fa-phone" style="color: #D10024;"></i> 1708 5959</li>
                        <li><i class="fa fa-envelope-o" style="color: #D10024;"></i> contacto@tuvch.mx</li>
                    </ul>
                </div>
            </div>

            <div class="col-md-4 col-xs-6 text-center">
                <div class="footer">
                    <h3 class="footer-title" style="color: white; text-transform: uppercase; margin-bottom: 30px;">Biblioteca Banorte</h3>
                    <p>Tecnológico Universitario del Valle de Chalco</p>
                    <img src="img/TUVCH.png" alt="Logo" style="width: 150px; filter: brightness(0) invert(1);">
                </div>
            </div>

            <div class="col-md-4 col-xs-6 text-right">
                <div class="footer">
                    <h3 class="footer-title" style="color: white; text-transform: uppercase; margin-bottom: 30px;">Nosotros</h3>
                    <ul class="footer-links" style="list-style: none; padding: 0;">
                        <li><a href="#" style="color: #B9BABC;">Aviso de Privacidad</a></li>
                        <li><a href="#" style="color: #B9BABC;">Términos y Condiciones</a></li>
                        <li><a href="#" style="color: #B9BABC;">Reglamento de Biblioteca</a></li>
                    </ul>
                </div>
            </div>
        </div>
        <hr style="border-color: #333;">
        <div class="row">
            <div class="col-md-12 text-center">
                <span class="copyright">
                    Copyright &copy; 2026 Todos los derechos reservados | TUVCH - Proyecto Aaron
                </span>
            </div>
        </div>
    </div>
</footer>