<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
</head>
<body class="bg-light">

<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <!-- HEADER -->
    <header class="text-white py-4 px-5" style="background:linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <div class="row align-items-center">
            <div class="col-auto">
                <img src="imagenes/logo.png" alt="Logo" width="85" class="rounded bg-white p-1">
            </div>
            <div class="col text-start">
                <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
                <p class="m-0 opacity-75 small">Inicia sesión para continuar</p>
            </div>
        </div>
    </header>

    <!-- NAV -->
    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos</a>
        <a class="nav-link text-dark" href="servicios.jsp"><i class="bi bi-gear-fill"></i> Servicios</a>
        <a class="nav-link text-dark" href="contacto.jsp"><i class="bi bi-envelope-fill"></i> Contacto</a>
        <a class="nav-link active fw-bold" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a>
    </nav>

    <!-- CONTENT -->
    <div class="content container py-5">
        <div class="row px-3">

            <!-- SECTION: Formulario Login -->
            <section class="col-md-8">
                <div class="card shadow mb-4" style="border-radius:15px; overflow:hidden;">
                    <div class="card-header text-white" style="background:#1a3a5c;">
                        <h2 class="mb-0 fs-4"><i class="bi bi-door-open-fill"></i> Ingreso al Sistema</h2>
                    </div>
                    <div class="card-body p-4">

                        <%-- Mensajes: error de acceso, o redirección desde productos --%>
                        <%
                            String error = (String) request.getAttribute("error");
                            String msg   = (String) request.getAttribute("mensaje");
                            String msgSesion = (String) session.getAttribute("mensajeLogin");
                            if (msgSesion != null) { session.removeAttribute("mensajeLogin"); }
                        %>
                        <% if (error != null) { %>
                            <div class="alert alert-danger"><i class="bi bi-x-circle-fill"></i> <%= error %></div>
                        <% } %>
                        <% if (msg != null) { %>
                            <div class="alert alert-info"><i class="bi bi-info-circle-fill"></i> <%= msg %></div>
                        <% } %>
                        <% if (msgSesion != null) { %>
                            <div class="alert alert-warning">
                                <i class="bi bi-lock-fill"></i> <strong><%= msgSesion %></strong>
                            </div>
                        <% } %>

                        <form action="acceso.jsp" method="post" id="formLogin" class="row g-3" novalidate>

                            <!-- 1. Email -->
                            <div class="col-md-6">
                                <label for="email" class="form-label fw-bold">
                                    <i class="bi bi-envelope-fill"></i> Correo Electrónico
                                </label>
                                <input type="email" class="form-control" id="email" name="txtEmail"
                                       placeholder="usuario@ejemplo.com" required>
                            </div>

                            <!-- 2. Password -->
                            <div class="col-md-6">
                                <label for="clave" class="form-label fw-bold">
                                    <i class="bi bi-lock-fill"></i> Contraseña
                                </label>
                                <input type="password" class="form-control" id="clave" name="txtClave" required>
                            </div>

                            <!-- 3. Botones -->
                            <div class="col-12 mt-3 text-center">
                                <button type="submit" class="btn btn-primary px-5 me-2">
                                    <i class="bi bi-box-arrow-in-right"></i> Login
                                </button>
                                <button type="reset" class="btn btn-secondary px-5">
                                    <i class="bi bi-eraser-fill"></i> Limpiar
                                </button>
                            </div>

                        </form>
                    </div>
                </div>

                <hr class="my-4">

                <!-- Registro (Práctica 04 - aside de login) -->
                <div class="text-center">
                    <h5 class="fw-normal mb-3">¿Aún no tienes cuenta?</h5>
                    <a href="registro.jsp" class="btn btn-success btn-lg shadow px-5">
                        <i class="bi bi-person-plus-fill"></i> Registrar Nuevo Usuario
                    </a>
                </div>
            </section>

            <!-- ASIDE: Desarrolladores -->
            <aside class="col-md-4 mt-4 mt-md-0">
                <div class="card p-4 text-center bg-light shadow-sm mb-3" style="border-radius:10px;">
                    <p class="fw-bold border-bottom pb-2 mb-4">
                        <i class="bi bi-person-badge-fill"></i> Desarrolladores
                    </p>
                    <div class="mb-4">
                        <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank" class="text-decoration-none">
                            <img src="iconos/linkedin.png" alt="LinkedIn" width="55" class="mb-2">
                            <h6 class="text-dark fw-bold m-0">LinkedIn</h6>
                        </a>
                    </div>
                    <hr>
                    <div class="mt-3">
                        <a href="https://github.com/laralemadanielalexander-star" target="_blank" class="text-decoration-none">
                            <img src="iconos/github.png" alt="GitHub" width="55" class="mb-2">
                            <h6 class="text-dark fw-bold m-0">GitHub</h6>
                        </a>
                    </div>
                </div>

                <!-- Info útil -->
                <div class="card p-3 shadow-sm" style="border-left:4px solid #f5a623;">
                    <h6 class="fw-bold"><i class="bi bi-shield-lock-fill text-warning"></i> Seguridad</h6>
                    <p class="small text-muted mb-0">
                        Tu información está protegida. Nunca compartimos tus datos personales con terceros.
                    </p>
                </div>
            </aside>

        </div>
    </div>

    <!-- FOOTER -->
    <footer class="bg-dark text-white text-center py-4">
        <ul class="list-inline mb-3">
            <li class="list-inline-item mx-2">
                <a href="https://www.facebook.com/daniel.lara.536538" target="_blank">
                    <img src="iconos/facebook.png" width="32" title="Facebook">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.instagram.com/daniel_alexander.11/" target="_blank">
                    <img src="iconos/instagram.png" width="32" title="Instagram">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.tiktok.com/@daniel038786" target="_blank">
                    <img src="iconos/tik-tok.png" width="32" title="TikTok">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank">
                    <img src="iconos/linkedin.png" width="32" title="LinkedIn">
                </a>
            </li>
            <li class="list-inline-item mx-2">
                <a href="https://github.com/laralemadanielalexander-star" target="_blank">
                    <img src="iconos/github.png" width="32" title="GitHub">
                </a>
            </li>
        </ul>
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>

</main>

<!-- MASCOTA VIRTUAL -->
<div id="mascota-container">
    <div id="mascota-burbuja">🔐 ¿Ya tienes cuenta?
¡Ingresa y accede a tus pedidos!</div>
    <div id="mascota" onclick="mascotaHabla()">📚</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Mascota virtual
    const frases = [
        "🔐 Ingresa con tu correo\ny contraseña.",
        "📝 ¿No tienes cuenta?\n¡Regístrate gratis!",
        "🔒 Tu sesión es segura\ncon nosotros.",
        "✏️ Bienvenido a\nPapelería Online!"
    ];
    let idx = 0;
    function mascotaHabla() {
        const b = document.getElementById('mascota-burbuja');
        b.style.display = 'block';
        b.textContent = frases[idx % frases.length];
        idx++;
        setTimeout(() => { b.style.display = 'none'; }, 3500);
    }
    setTimeout(mascotaHabla, 1200);
</script>
</body>
</html>
