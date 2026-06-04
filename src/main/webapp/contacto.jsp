<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contacto | Papelería Online</title>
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
                <h2 class="h5 m-0" style="color:#f5a623;">Contáctanos</h2>
            </div>
        </div>
    </header>

    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos</a>
        <a class="nav-link text-dark" href="servicios.jsp"><i class="bi bi-gear-fill"></i> Servicios</a>
        <a class="nav-link active fw-bold" href="contacto.jsp"><i class="bi bi-envelope-fill"></i> Contacto</a>
        <a class="nav-link text-dark" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a>
    </nav>

    <div class="content container py-4">
        <div class="row px-2">
            <section class="col-md-8">
                <h3 class="border-bottom pb-2 mb-4">
                    <i class="bi bi-envelope-fill text-primary"></i> Formulario de Contacto
                </h3>

                <div class="card shadow p-4">
                    <form action="#" method="post" class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Nombre</label>
                            <input type="text" class="form-control" placeholder="Tu nombre" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Correo Electrónico</label>
                            <input type="email" class="form-control" placeholder="correo@ejemplo.com" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label fw-bold">Asunto</label>
                            <input type="text" class="form-control" placeholder="Asunto del mensaje" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label fw-bold">Mensaje</label>
                            <textarea class="form-control" rows="5" placeholder="Escribe tu mensaje aquí..." required></textarea>
                        </div>
                        <div class="col-12 text-center">
                            <button type="submit" class="btn btn-primary px-5">
                                <i class="bi bi-send-fill"></i> Enviar Mensaje
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Mapa de ubicación -->
                <div class="mt-4">
                    <h5><i class="bi bi-geo-alt-fill text-danger"></i> Dónde encontrarnos</h5>
                    <div style="border-radius:10px; overflow:hidden; border:2px solid #2980b9;">
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d15952.041935568357!2d-78.52495!3d-0.22984999999999998!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x91d59a4002427c9f%3A0x44b991e158ef5572!2sQuito%2C%20Ecuador!5e0!3m2!1ses!2sec!4v1700000000000!5m2!1ses!2sec"
                            width="100%" height="280" style="border:0;" allowfullscreen="" loading="lazy">
                        </iframe>
                    </div>
                    <div class="mt-2">
                        <p class="mb-1"><i class="bi bi-pin-map text-danger"></i> <strong>Dirección:</strong> Quito, Ecuador</p>
                        <p class="mb-1"><i class="bi bi-telephone text-success"></i> <strong>Teléfono:</strong> +593 99 000 0000</p>
                        <p class="mb-0"><i class="bi bi-clock text-primary"></i> <strong>Horario:</strong> Lun-Vie 8:00-18:00 | Sáb 9:00-14:00</p>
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
                <div class="card p-3 shadow-sm" style="border-left:4px solid #f5a623;">
                    <h6 class="fw-bold"><i class="bi bi-headset text-warning"></i> Soporte</h6>
                    <p class="small text-muted mb-1">📧 info@papeleria.com</p>
                    <p class="small text-muted mb-0">📞 +593 99 000 0000</p>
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
    <div id="mascota-burbuja">💬 ¿Tienes dudas?
¡Escríbenos!</div>
    <div id="mascota" onclick="mascotaHabla()">📚</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function mascotaHabla() {
        const b = document.getElementById('mascota-burbuja');
        b.style.display = 'block';
        b.textContent = "💬 ¡Estamos aquí\npara ayudarte!";
        setTimeout(() => { b.style.display = 'none'; }, 3500);
    }
    setTimeout(mascotaHabla, 1000);
</script>
</body>
</html>
