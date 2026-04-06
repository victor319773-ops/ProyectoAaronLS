<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>

<%
    // Conexión a la base de datos
    Connection conexion = null;
    try {
        // Se recomienda usar el driver actualizado cj
        Class.forName("com.mysql.cj.jdbc.Driver");
        conexion = DriverManager.getConnection("jdbc:mysql://localhost/bdjavaweb", "root", "");
    } catch (Exception e) {
        // Esto ayudará a ver si hay errores de conexión en la página
        System.out.println("Error de conexión: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <title>Pagina 2 RUBIO Aplicacion WEB</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="Icon" type="image/png" href="img/logoicono.png">

        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css">

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css"/>
        <link type="text/css" rel="stylesheet" href="css/style.css"/>
        <link rel="stylesheet" type="text/css" href="css/ventanas.css">
    </head>

    <body>
        <header
            <header style="background-color: #15161D; padding: 20px 0;">
    <div class="container">
        <div class="row" style="display: flex; align-items: center;">
            <div class="col-md-9">
                <img src="img/TUVCH.png" alt="Logo TUVCH" style="height: 80px; width: auto;">
            </div>
            <div class="col-md-3 text-right">
                <ul style="list-style: none; color: #4495D1; font-size: 14px;">
                    <li><i class="fa fa-bars"></i> Menu</li>
                    <li><i class="fa fa-user-o"></i> Iniciar Sesión</li>
                    <li><i class="fa fa-check"></i> Registrarme</li>
                </ul>
            </div>
        </div>
    </div>
</header>
        

        <nav id="navigation">
            <div class="container">
                <div id="responsive-nav">
                    <ul class="main-nav nav navbar-nav">
                        <li><a href="index.html">Inicio</a></li>
                        <li><a href="buscar.jsp">Buscar</a></li>
                        <li><a href="catalogo.jsp">Catálogo</a></li>
                        <li><a href="#openModal">Acerca de</a></li>
                    </ul>
                </div>
            </div>
        </nav>

       <div id="openModal" class="modalDialog">
    <div id="contenidomod">
        <a href="#close" title="Close" class="close">X</a>
        <h2>Biblioteca Banorte</h2>
        <p>Somos una unidad ubicada dentro del Tecnológico Universitario del Valle de Chalco,</p>
        <p>con el único propósito de brindar a la comunidad estudiantil las herramientas necesarias para su desarrollo profesional.</p>
    </div>
</div>

<div id="navigation"> </div>

<div class="section"> <div class="container">
        <div class="row">
            <div class="col-md-4 col-md-offset-4 order-details">
                </div>
        </div>
    </div>
</div>

        <div class="section" style="background-color: #f4f4f4; padding: 50px 0;">
    <div class="container">
        <div class="row">
            <div class="col-md-4 col-md-offset-4 order-details" style="background: white; padding: 30px; border-radius: 10px; box-shadow: 0px 0px 15px rgba(0,0,0,0.1);">
                <div class="section-title text-center">
                    <img src="img/loguin.jpg" alt="Icono Alumno" style="width: 80px; margin-bottom: 15px;">
                    <h3 class="title" style="color: #D10024;">ALUMNO</h3>
                    <p>Ingresa tus credenciales para acceder</p>
                </div>

                <form action="ControladorUsuario" method="POST" autocomplete="off">
                    <div class="form-group">
                        <label><i class="fa fa-id-card"></i> Matrícula</label>
                        <input class="input form-control" type="text" placeholder="Ej: 2024001" required name="txtmatricula">
                    </div>
                    <div class="form-group">
                        <label><i class="fa fa-lock"></i> Contraseña</label>
                        <input class="input form-control" type="password" placeholder="********" required name="txtpass">
                    </div>
                    <div class="text-center">
                        <button type="submit" name="accion" value="Ingresar" class="primary-btn btn-block" style="background-color: #D10024; color: white; border: none; padding: 10px; border-radius: 5px; font-weight: bold;">
                            INGRESAR
                        </button>
                    </div>
                </form>

                <div class="text-center" style="margin-top: 20px;">
                    <p>¿No tienes cuenta? <a href="rAlumno.jsp" style="color: #D10024; font-weight: bold;">Regístrate Aquí</a></p>
                </div>
            </div>
        </div>
    </div>
</div>
                </form>
                <div style="margin-top: 20px;">
                    <p><center>¿No tienes cuenta? Registrate <a href="rAlumno.jsp">Aquí</a></center></p>
                </div>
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