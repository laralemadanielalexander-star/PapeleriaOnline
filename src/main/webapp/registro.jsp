<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
    <style>
        #edadCalculada { font-size: 0.88rem; margin-top: 4px; display: block; }
    </style>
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
                <h2 class="h5 m-0" style="color:#f5a623;">Registro de Nuevo Cliente</h2>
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
    <div class="content container py-4">
        <div class="row px-3">

            <!-- SECTION: Formulario Registro (Práctica 04 + 07) -->
            <section class="col-md-8">
                <div class="card shadow">
                    <div class="card-header text-white" style="background:#1a3a5c;">
                        <h2 class="mb-0 fs-4">
                            <i class="bi bi-person-plus-fill"></i> Registro de Nuevo Cliente
                        </h2>
                    </div>
                    <div class="card-body">
                        <%-- Mostrar mensajes si viene de nuevoCliente.jsp --%>
                        <%
                            String resultado = (String) request.getAttribute("resultado");
                            String errReg    = (String) request.getAttribute("error");
                        %>
                        <% if (resultado != null) { %>
                            <div class="alert alert-success">
                                <i class="bi bi-check-circle-fill"></i> <%= resultado %>
                            </div>
                        <% } %>
                        <% if (errReg != null) { %>
                            <div class="alert alert-danger">
                                <i class="bi bi-x-circle-fill"></i> <%= errReg %>
                            </div>
                        <% } %>

                        <%-- 
                            FORMULARIO - Práctica 04 y 07
                            action="nuevoCliente.jsp" -> procesa e inserta en BD
                        --%>
                        <form action="nuevoCliente.jsp" method="post" id="formRegistro" class="row g-3" novalidate>

                            <!-- 1. Nombre -->
                            <div class="col-md-6">
                                <label for="nombre" class="form-label fw-bold">
                                    <i class="bi bi-person-fill"></i> Nombres y Apellidos
                                </label>
                                <input type="text" class="form-control" id="nombre" name="txtNombre" 
                                       placeholder="Juan Pérez" required>
                            </div>

                            <!-- 2. Cédula con detección de provincia -->
                            <div class="col-md-6">
                                <label for="cedula" class="form-label fw-bold">
                                    <i class="bi bi-card-text"></i> Cédula (10 dígitos)
                                </label>
                                <input type="text" class="form-control" id="cedula" name="txtCedula"
                                       maxlength="10" placeholder="1700000000" required>
                                <!-- Input oculto para enviar nombre de provincia (Práctica 04) -->
                                <input type="hidden" id="txtProvincia" name="txtProvincia" value="">
                                <div id="provinciaDetectada" class="form-text text-primary fw-bold"></div>
                                <div class="invalid-feedback">Debe ingresar exactamente 10 dígitos.</div>
                            </div>

                            <!-- 3. Estado Civil (SELECT - se envía a BD como id_est) -->
                            <div class="col-md-12">
                                <label for="estado" class="form-label fw-bold">
                                    <i class="bi bi-hearts"></i> Estado Civil
                                </label>
                                <select class="form-select" id="estado" name="cmbEstado">
                                    <option value="1">Soltero/a</option>
                                    <option value="2">Casado/a</option>
                                    <option value="3">Divorciado/a</option>
                                    <option value="4">Viudo/a</option>
                                </select>
                            </div>

                            <!-- 4. Lugar de Residencia (radio) -->
                            <div class="col-md-4">
                                <label class="form-label d-block fw-bold">
                                    <i class="bi bi-geo-alt-fill"></i> Residencia
                                </label>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rdResidencia" value="Sur" checked>
                                    <label class="form-check-label">Sur</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rdResidencia" value="Norte">
                                    <label class="form-check-label">Norte</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rdResidencia" value="Centro">
                                    <label class="form-check-label">Centro</label>
                                </div>
                            </div>

                            <!-- 5. Foto de Perfil (file) -->
                            <div class="col-md-4">
                                <label for="foto" class="form-label fw-bold">
                                    <i class="bi bi-camera-fill"></i> Foto de Perfil
                                </label>
                                <input type="file" class="form-control" id="foto" name="fileFoto" accept=".jpg,.jpeg,.png">
                            </div>

                            <!-- 6. Mes/Año Nacimiento (month) -->
                            <div class="col-md-4">
                                <label for="fecha" class="form-label fw-bold">
                                    <i class="bi bi-calendar-date-fill"></i> Mes/Año Nacimiento
                                </label>
                                <input type="month" class="form-control" id="fecha" name="mFecha" required>
                                <div id="edadCalculada" class="form-text text-success fw-bold"></div>
                            </div>

                            <!-- 7. Color Favorito (color) -->
                            <div class="col-md-12">
                                <label for="color" class="form-label fw-bold">
                                    <i class="bi bi-palette-fill"></i> Color Favorito
                                </label>
                                <input type="color" class="form-control form-control-color w-100" 
                                       id="color" name="cColor" value="#1a3a5c">
                            </div>

                            <!-- 8. Correo (validación email - Práctica 07 req. 6) -->
                            <div class="col-md-6">
                                <label for="email" class="form-label fw-bold">
                                    <i class="bi bi-envelope-fill"></i> Correo Electrónico
                                </label>
                                <input type="email" class="form-control" id="email" name="txtEmail"
                                       placeholder="usuario@ejemplo.com" required>
                                <div class="invalid-feedback">Ingresa un correo válido.</div>
                            </div>

                            <!-- 9. Contraseña (mín 6 caracteres - Práctica 07 req. 7) -->
                            <div class="col-md-6">
                                <label for="clave" class="form-label fw-bold">
                                    <i class="bi bi-lock-fill"></i> Contraseña
                                </label>
                                <input type="password" class="form-control" id="clave" name="txtClave" 
                                       minlength="6" required>
                                <div class="form-text text-muted">Mínimo 6 caracteres.</div>
                                <div class="invalid-feedback">La clave debe tener al menos 6 caracteres.</div>
                            </div>

                            <!-- 10. Botones -->
                            <div class="col-12 mt-4 text-center">
                                <button type="submit" class="btn btn-primary px-5 me-2" onclick="return validarForm()">
                                    <i class="bi bi-save-fill"></i> Registrar
                                </button>
                                <button type="reset" class="btn btn-secondary px-5">
                                    <i class="bi bi-eraser-fill"></i> Borrar
                                </button>
                            </div>

                        </form>
                    </div>
                </div>
            </section><!-- /section -->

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

                <!-- Info registro -->
                <div class="card p-3 shadow-sm" style="border-left:4px solid #f5a623;">
                    <h6 class="fw-bold"><i class="bi bi-info-circle-fill text-warning"></i> ¿Por qué registrarte?</h6>
                    <ul class="list-unstyled small text-muted mb-0">
                        <li>✅ Acceso a precios especiales</li>
                        <li>✅ Seguimiento de pedidos</li>
                        <li>✅ Historial de compras</li>
                        <li>✅ Ofertas exclusivas</li>
                    </ul>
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
    <div id="mascota-burbuja">📝 ¡Regístrate gratis!
Accede a descuentos exclusivos.</div>
    <div id="mascota" onclick="mascotaHabla()">📚</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // ===== DETECCIÓN DE PROVINCIA POR CÉDULA (Práctica 04) =====
    const provincias = {
        "01":"Azuay","02":"Bolívar","03":"Cañar","04":"Carchi","05":"Cotopaxi",
        "06":"Chimborazo","07":"El Oro","08":"Esmeraldas","09":"Guayas","10":"Imbabura",
        "11":"Loja","12":"Los Ríos","13":"Manabí","14":"Morona Santiago","15":"Napo",
        "16":"Pastaza","17":"Pichincha","18":"Tungurahua","19":"Zamora Chinchipe",
        "20":"Galápagos","21":"Sucumbíos","22":"Orellana","23":"Sto. Domingo Tsáchilas",
        "24":"Santa Elena","30":"Exterior"
    };

    document.getElementById('cedula').addEventListener('input', function() {
        const cedula = this.value;
        const display = document.getElementById('provinciaDetectada');
        const oculto  = document.getElementById('txtProvincia');
        if (cedula.length >= 2) {
            const cod  = cedula.substring(0, 2);
            const prov = provincias[cod] || "Desconocida";
            display.textContent = "📍 Provincia: " + prov;
            oculto.value = prov;
        } else {
            display.textContent = "";
            oculto.value = "";
        }
    });

    // ===== CÁLCULO DE EDAD (Práctica 04) =====
    document.getElementById('fecha').addEventListener('change', function() {
        const val = this.value;
        const disp = document.getElementById('edadCalculada');
        if (val) {
            const hoy = new Date();
            const [anio, mes] = val.split('-').map(Number);
            let edad = hoy.getFullYear() - anio;
            if (hoy.getMonth() + 1 < mes) edad--;
            disp.textContent = "🎂 Edad calculada: " + edad + " años";
        }
    });

    // ===== VALIDACIÓN FORMULARIO (Práctica 07 req. 6 y 7) =====
    function validarForm() {
        const email = document.getElementById('email').value;
        const clave = document.getElementById('clave').value;
        const nombre = document.getElementById('nombre').value.trim();
        const cedula = document.getElementById('cedula').value.trim();

        if (nombre === '') { alert('Por favor ingresa tu nombre completo.'); return false; }
        if (cedula.length !== 10 || isNaN(cedula)) { alert('La cédula debe tener exactamente 10 dígitos.'); return false; }
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) { alert('Por favor ingresa un correo electrónico válido.'); return false; }
        if (clave.length < 6) { alert('La contraseña debe tener mínimo 6 caracteres.'); return false; }
        return true;
    }

    // ===== MASCOTA VIRTUAL =====
    const frases = [
        "📝 ¡Completa el formulario\npara registrarte!",
        "🔒 Tu clave debe tener\nmínimo 6 caracteres.",
        "📍 Detectamos tu provincia\nautomáticamente.",
        "✅ ¡Ya casi terminas!\nRevisa tus datos."
    ];
    let idx = 0;
    function mascotaHabla() {
        const b = document.getElementById('mascota-burbuja');
        b.style.display = 'block';
        b.textContent = frases[idx % frases.length];
        idx++;
        setTimeout(() => { b.style.display = 'none'; }, 3500);
    }
    setTimeout(mascotaHabla, 1500);
</script>
</body>
</html>
