<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Verificar sesión activa
    String usuario = (String) session.getAttribute("usuarioNombre");
    Integer perfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String rolNombre = (perfil != null && perfil == 1) ? "Administrador" : 
                       (perfil != null && perfil == 3) ? "Vendedor" : "Cliente";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bienvenido | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
</head>
<body class="bg-light">

<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <header class="text-white py-4 px-5" style="background:linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <div class="row align-items-center">
            <div class="col-auto">
                <img src="imagenes/logo.png" alt="Logo" width="85" class="rounded bg-white p-1">
            </div>
            <div class="col text-start">
                <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
                <h2 class="h5 m-0" style="color:#f5a623;">Portal Privado</h2>
            </div>
        </div>
    </header>

    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos</a>
        <a class="nav-link text-dark" href="logout.jsp" class="ms-auto">
            <i class="bi bi-box-arrow-right text-danger"></i> <span class="text-danger">Cerrar Sesión</span>
        </a>
    </nav>

    <div class="content container py-5">
        <div class="row px-3 justify-content-center">
            <section class="col-md-8 text-center">
                <div class="card shadow p-5">
                    <div style="font-size:5rem;">🎉</div>
                    <h2 class="fw-bold mt-3">¡Bienvenido/a, <span style="color:#1a3a5c;"><%= usuario %></span>!</h2>
                    <p class="text-muted">Has iniciado sesión correctamente como <strong><%= rolNombre %></strong>.</p>
                    <hr>
                    <div class="row g-3 mt-2">
                        <div class="col-md-4">
                            <a href="productos.jsp" class="btn btn-primary w-100 py-3">
                                <i class="bi bi-bag-fill fs-4 d-block mb-1"></i>
                                Ver Productos
                            </a>
                        </div>
                        <div class="col-md-4">
                            <a href="servicios.jsp" class="btn btn-outline-primary w-100 py-3">
                                <i class="bi bi-gear-fill fs-4 d-block mb-1"></i>
                                Servicios
                            </a>
                        </div>
                        <div class="col-md-4">
                            <a href="logout.jsp" class="btn btn-danger w-100 py-3">
                                <i class="bi bi-box-arrow-right fs-4 d-block mb-1"></i>
                                Cerrar Sesión
                            </a>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4">
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>

</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
