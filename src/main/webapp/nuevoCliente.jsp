<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.seguridad.Usuario" %>
<%
    // ===== PROCESAMIENTO DE REGISTRO =====
    // Práctica 07 - Capa de Negocios: ingresarCliente()
    
    String nombre   = request.getParameter("txtNombre");
    String cedula   = request.getParameter("txtCedula");
    String provincia= request.getParameter("txtProvincia");
    String foto     = request.getParameter("fileFoto");
    String fecha    = request.getParameter("mFecha");
    String color    = request.getParameter("cColor");
    String correo   = request.getParameter("txtEmail");
    String clave    = request.getParameter("txtClave");
    String residencia = request.getParameter("rdResidencia");
    String estadoStr  = request.getParameter("cmbEstado");

    // Validaciones básicas
    if (nombre == null || nombre.trim().isEmpty() ||
        correo == null || correo.trim().isEmpty() ||
        clave  == null || clave.trim().isEmpty()) {
        request.setAttribute("error", "Faltan datos obligatorios. Por favor completa el formulario.");
        request.getRequestDispatcher("registro.jsp").forward(request, response);
        return;
    }

    if (clave.length() < 6) {
        request.setAttribute("error", "La contraseña debe tener mínimo 6 caracteres.");
        request.getRequestDispatcher("registro.jsp").forward(request, response);
        return;
    }

    int idEstado = 1; // Soltero por defecto
    try { idEstado = Integer.parseInt(estadoStr); } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado Registro | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
</head>
<body class="bg-light">

<%
    // ===== LLAMADA AL MÉTODO ingresarCliente() - Práctica 07 =====
    Usuario usuario = new Usuario();
    usuario.setPerfil(2); // CLIENTE
    usuario.setEstadoCivil(idEstado);
    usuario.setNombre(nombre);
    usuario.setCedula(cedula);
    usuario.setCorreo(correo);
    usuario.setClave(clave);

    String resultado = usuario.ingresarCliente();
    boolean exito = "Insercion correcta".equals(resultado);
%>

<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <!-- HEADER -->
    <header class="text-white py-4 px-5" style="background:linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <div class="row align-items-center">
            <div class="col-auto">
                <img src="imagenes/logo.png" alt="Logo" width="85" class="rounded bg-white p-1">
            </div>
            <div class="col text-start">
                <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
                <h2 class="h5 m-0" style="color:#f5a623;">Resultado del Registro</h2>
            </div>
        </div>
    </header>

    <!-- NAV -->
    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos</a>
        <a class="nav-link text-dark" href="servicios.jsp"><i class="bi bi-gear-fill"></i> Servicios</a>
        <a class="nav-link text-dark" href="contacto.jsp"><i class="bi bi-envelope-fill"></i> Contacto</a>
        <a class="nav-link text-dark" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a>
    </nav>

    <!-- CONTENT -->
    <div class="content container py-5">
        <div class="row px-3">

            <section class="col-md-8">
                <% if (exito) { %>
                <!-- ===== ÉXITO ===== -->
                <div class="alert alert-success shadow">
                    <h1 class="display-6 text-center">
                        <i class="bi bi-check-circle-fill"></i> ¡Registro Exitoso!
                    </h1>
                    <hr>
                    <p class="text-center fs-5">
                        Bienvenido/a, <strong><%= nombre %></strong>. 
                        Ya eres parte de Papelería Online. 🎉
                    </p>

                    <!-- Práctica 04 & 07: mostrar datos registrados -->
                    <ul class="list-group list-group-flush shadow-sm mt-4">
                        <li class="list-group-item">
                            <i class="bi bi-card-text text-primary"></i>
                            <strong> Cédula:</strong> <%= cedula %>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-geo-alt-fill text-danger"></i>
                            <strong> Provincia de Origen:</strong> 
                            <%= (provincia != null && !provincia.isEmpty()) ? provincia : "No detectada" %>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-camera-fill text-secondary"></i>
                            <strong> Foto de perfil:</strong> 
                            <span class="text-primary">
                                <%= (foto != null && !foto.isEmpty()) ? foto : "No cargada" %>
                            </span>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-calendar-date-fill text-info"></i>
                            <strong> Mes de Nacimiento:</strong> 
                            <%= (fecha != null) ? fecha : "N/A" %>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-geo-fill text-success"></i>
                            <strong> Residencia:</strong> 
                            <%= (residencia != null) ? residencia : "N/A" %>
                        </li>
                        <li class="list-group-item d-flex align-items-center">
                            <i class="bi bi-palette-fill text-warning me-1"></i>
                            <strong class="me-2"> Color Favorito:</strong>
                            <div style="width:50px; height:25px; background-color:<%= (color!=null?color:"#1a3a5c") %>; border:1px solid #000; border-radius:5px;"></div>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-envelope-fill text-primary"></i>
                            <strong> Correo:</strong> <%= correo %>
                        </li>
                    </ul>

                    <div class="mt-4 text-center">
                        <a href="registro.jsp" class="btn btn-outline-primary px-4 me-2">
                            <i class="bi bi-arrow-left"></i> Volver al Formulario
                        </a>
                        <%-- Práctica 07 req. 11: link a login.jsp --%>
                        <a href="login.jsp" class="btn btn-success px-4">
                            <i class="bi bi-door-open-fill"></i> Iniciar Sesión
                        </a>
                    </div>
                </div>

                <% } else { %>
                <!-- ===== ERROR ===== -->
                <div class="alert alert-danger shadow">
                    <h2><i class="bi bi-x-circle-fill"></i> Error en el Registro</h2>
                    <hr>
                    <p>No se pudo completar el registro. Detalle del error:</p>
                    <code><%= resultado %></code>
                    <div class="mt-4 text-center">
                        <a href="registro.jsp" class="btn btn-outline-danger px-4">
                            <i class="bi bi-arrow-left"></i> Intentar nuevamente
                        </a>
                    </div>
                </div>
                <% } %>
            </section>

            <!-- ASIDE -->
            <aside class="col-md-4 mt-4 mt-md-0">
                <div class="card p-4 text-center bg-light shadow-sm mb-3" style="border-radius:10px;">
                    <p class="fw-bold border-bottom pb-2 mb-4">
                        <i class="bi bi-code-slash"></i> Desarrolladores
                    </p>
                    <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank" class="text-decoration-none mb-3 d-block">
                        <img src="iconos/linkedin.png" alt="LinkedIn" width="55" class="mb-1">
                        <p class="text-dark fw-bold m-0 small">LinkedIn</p>
                    </a>
                    <hr>
                    <a href="https://github.com/laralemadanielalexander-star" target="_blank" class="text-decoration-none d-block">
                        <img src="iconos/github.png" alt="GitHub" width="55" class="mb-1">
                        <p class="text-dark fw-bold m-0 small">GitHub</p>
                    </a>
                </div>
            </aside>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="bg-dark text-white text-center py-4">
        <ul class="list-inline mb-3">
            <li class="list-inline-item mx-2">
                <a href="https://www.facebook.com/daniel.lara.536538" target="_blank">
                    <img src="iconos/facebook.png" width="32">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.instagram.com/daniel_alexander.11/" target="_blank">
                    <img src="iconos/instagram.png" width="32">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.tiktok.com/@daniel038786" target="_blank">
                    <img src="iconos/tik-tok.png" width="32">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank">
                    <img src="iconos/linkedin.png" width="32">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://github.com/laralemadanielalexander-star" target="_blank">
                    <img src="iconos/github.png" width="32">
                </a>
            </li>
        </ul>
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>

</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
