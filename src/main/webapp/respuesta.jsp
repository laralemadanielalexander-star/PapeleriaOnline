<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String nombre   = request.getParameter("txtNombre");
    String cedula   = request.getParameter("txtCedula");
    String provincia= request.getParameter("txtProvincia");
    String foto     = request.getParameter("fileFoto");
    String fecha    = request.getParameter("mFecha");
    String color    = request.getParameter("cColor");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Respuesta | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <header class="text-white py-4 px-5" style="background:linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
        <p class="m-0 opacity-75">Resultado del Formulario</p>
    </header>

    <div class="container py-5">
        <div class="alert alert-success shadow">
            <h1 class="display-6 text-center"><i class="bi bi-check-circle-fill"></i> ¡Registro Exitoso!</h1>
            <hr>
            <p class="text-center">Bienvenido/a, <strong><%= (nombre!=null?nombre:"Usuario") %></strong>.</p>
            <ul class="list-group list-group-flush shadow-sm mt-3">
                <li class="list-group-item"><strong>Cédula:</strong> <%= (cedula!=null?cedula:"N/A") %></li>
                <li class="list-group-item"><strong>Provincia de Origen:</strong> <%= (provincia!=null?provincia:"No detectada") %></li>
                <li class="list-group-item"><strong>Foto de perfil:</strong> <%= (foto!=null&&!foto.isEmpty()?foto:"No cargada") %></li>
                <li class="list-group-item"><strong>Mes de Nacimiento:</strong> <%= (fecha!=null?fecha:"N/A") %></li>
                <li class="list-group-item d-flex align-items-center">
                    <strong class="me-2">Color Favorito:</strong>
                    <div style="width:50px;height:25px;background-color:<%= (color!=null?color:"#1a3a5c") %>;border:1px solid #000;border-radius:5px;"></div>
                </li>
            </ul>
            <div class="mt-4 text-center">
                <a href="registro.jsp" class="btn btn-outline-primary me-2">← Volver al Formulario</a>
                <a href="login.jsp" class="btn btn-success">Iniciar Sesión →</a>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-3">
        <p class="m-0 small">&copy; 2026 Papelería Online</p>
    </footer>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
