<%-- 
    Document   : Principal
    Created on : 21 mar. 2026, 14:08:59
    Author     : victo
--%>


<%@page import="java.util.List"%>
<%@page import="Modelo.Usuario"%>
<%@page import="Modelo.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Panel de Control - TUVCH</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    </head>
    <body>
        <div class="container mt-5">
            <h2 class="text-center mb-4">LISTA DE USUARIOS</h2>
            
            <table class="table table-bordered text-center">
                <thead class="thead-light">
                    <tr>
                        <th>ID</th>
                        <th>Usuario (Matrícula)</th>
                        <th>Password</th>
                        <th>Operaciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        // Instanciamos el DAO y traemos la lista
                        UsuarioDAO dao = new UsuarioDAO();
                        List<Usuario> lista = dao.listar();
                        
                        // REGLA DE ORO: Si aquí usas "u", abajo usas "u"
                        for (Usuario u : lista) {
                    %>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><%= u.getMatricula() %></td>
                        <td><%= u.getPassword() %></td>
                        <td>
                            <button class="btn btn-warning btn-sm">
                                <i class="fa fa-edit"></i> Editar
                            </button>
                            <button class="btn btn-danger btn-sm">
                                <i class="fa fa-trash"></i> Eliminar
                            </button>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div class="text-center mt-3">
                <p><strong>Fecha y hora del sistema:</strong> <%= new java.util.Date() %></p>
            </div>
        </div>

        <footer id="footer" style="background-color: #15161D; color: #B9BABC; padding-top: 50px; padding-bottom: 30px; margin-top: 50px;">
            <div class="container">
                <div class="row">
                    <div class="col-md-4 col-xs-6">
                        <div class="footer">
                            <h3 class="footer-title" style="color: white; text-transform: uppercase; margin-bottom: 30px;">Contáctanos</h3>
                            <ul class="footer-links" style="list-style: none; padding: 0;">
                                <li><i class="fa fa-map-marker" style="color: #D10024;"></i> Av. Tezozómoc s/n, Valle de Chalco.</li>
                                <li><i class="fa fa-phone" style="color: #D10024;"></i> 1708 5959</li>
                                <li><i class="fa fa-envelope" style="color: #D10024;"></i> contacto@tuvch.mx</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-md-4 col-xs-6 text-center">
                        <div class="footer">
                            <h3 class="footer-title" style="color: white; text-transform: uppercase; margin-bottom: 30px;">Biblioteca Banorte</h3>
                            <p>Tecnológico Universitario del Valle de Chalco</p>
                            <img src="img/TUVCH.png" alt="Logo TUVCH" style="width: 150px; filter: brightness(0) invert(1);">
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
    </body>
</html>