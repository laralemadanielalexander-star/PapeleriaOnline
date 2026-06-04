<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Servicios | Papelería Online</title>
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
                <h2 class="h5 m-0" style="color:#f5a623;">Nuestros Servicios</h2>
            </div>
        </div>
    </header>

    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos</a>
        <a class="nav-link active fw-bold" href="servicios.jsp"><i class="bi bi-gear-fill"></i> Servicios</a>
        <a class="nav-link text-dark" href="contacto.jsp"><i class="bi bi-envelope-fill"></i> Contacto</a>
        <a class="nav-link text-dark" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a>
    </nav>

    <div class="content container py-4">
        <div class="row px-2">
            <section class="col-md-8">
                <h3 class="border-bottom pb-2 mb-4"><i class="bi bi-gear-fill text-primary"></i> Servicios Disponibles</h3>
                <div class="row g-4">
                    <div class="col-md-6">
                        <div class="card p-4 text-center shadow-sm h-100">
                            <div style="font-size:3rem;">🖨️</div>
                            <h5 class="mt-2 fw-bold">Impresión y Copias</h5>
                            <p class="text-muted small">Impresión a color y blanco/negro. Copias simples y doble cara.</p>
                            <span class="badge bg-primary">Desde $0.10 c/u</span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card p-4 text-center shadow-sm h-100">
                            <div style="font-size:3rem;">📦</div>
                            <h5 class="mt-2 fw-bold">Envío a Domicilio</h5>
                            <p class="text-muted small">Entregamos tus productos directamente en tu puerta en Quito.</p>
                            <span class="badge bg-success">Gratis +$15</span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card p-4 text-center shadow-sm h-100">
                            <div style="font-size:3rem;">🎨</div>
                            <h5 class="mt-2 fw-bold">Diseño Gráfico</h5>
                            <p class="text-muted small">Logos, afiches, tarjetas de presentación y más.</p>
                            <span class="badge bg-warning text-dark">Consultar precio</span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card p-4 text-center shadow-sm h-100">
                            <div style="font-size:3rem;">📚</div>
                            <h5 class="mt-2 fw-bold">Empastado</h5>
                            <p class="text-muted small">Empastado de documentos, tesis, proyectos y revistas.</p>
                            <span class="badge bg-info text-white">Desde $3.00</span>
                        </div>
                    </div>
                </div>
            </section>

            <aside class="col-md-4 mt-4 mt-md-0">
                <div class="card p-4 text-center bg-light shadow-sm mb-3">
                    <p class="fw-bold border-bottom pb-2 mb-3">Desarrolladores</p>
                    <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank" class="text-decoration-none mb-2 d-block">
                        <img src="iconos/linkedin.png" width="48"> <small class="d-block">LinkedIn</small>
                    </a>
                    <hr>
                    <a href="https://github.com/laralemadanielalexander-star" target="_blank" class="text-decoration-none d-block">
                        <img src="iconos/github.png" width="48"> <small class="d-block">GitHub</small>
                    </a>
                </div>
            </aside>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4">
        <ul class="list-inline mb-3">
            <li class="list-inline-item mx-2"><a href="https://www.facebook.com/daniel.lara.536538" target="_blank"><img src="iconos/facebook.png" width="32"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.instagram.com/daniel_alexander.11/" target="_blank"><img src="iconos/instagram.png" width="32"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.tiktok.com/@daniel038786" target="_blank"><img src="iconos/tik-tok.png" width="32"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank"><img src="iconos/linkedin.png" width="32"></a></li>
            <li class="list-inline-item mx-2"><a href="https://github.com/laralemadanielalexander-star" target="_blank"><img src="iconos/github.png" width="32"></a></li>
        </ul>
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>

</main>

<div id="mascota-container">
    <div id="mascota-burbuja">⚙️ ¡Conoce nuestros\nservicios disponibles!</div>
    <div id="mascota" onclick="mascotaHabla()">📚</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function mascotaHabla() {
        const b = document.getElementById('mascota-burbuja');
        b.style.display = 'block';
        b.textContent = "⚙️ ¡Tenemos impresión,\nempastado y más!";
        setTimeout(() => { b.style.display = 'none'; }, 3500);
    }
    setTimeout(mascotaHabla, 1000);
</script>
</body>
</html>
