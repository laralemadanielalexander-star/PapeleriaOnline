<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Papelería Online | Inicio</title>
    <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        /* Tarjetas de producto */
        .product-card {
            border: 1px solid #dee2e6;
            border-radius: 12px;
            padding: 12px;
            text-align: center;
            transition: transform 0.2s, box-shadow 0.2s;
            background: #fff;
        }
        .product-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .product-card .emoji { font-size: 3rem; }
        .product-card h6 { font-weight: 700; margin: 8px 0 4px; }
        .product-card .price { color: #1a3a5c; font-weight: bold; }
        /* Sketchfab */
        .ar-frame { border-radius: 12px; overflow: hidden; border: 2px solid #f5a623; }
        /* Mapa */
        .map-frame { border-radius: 10px; overflow: hidden; border: 2px solid #2980b9; }
    </style>
</head>
<body>

<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <!-- ===== HEADER ===== -->
    <header class="text-white py-4 px-5" style="background: linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <div class="row align-items-center">
            <div class="col-auto">
                <img src="imagenes/logo.png" alt="Logo Papelería" width="90" class="rounded bg-white p-1">
            </div>
            <div class="col text-start">
                <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
                <h2 class="destacado h5 m-0" style="color:#f5a623;">Todo para tu aprendizaje</h2>
                <p class="fw-light small m-0 opacity-75">Útiles escolares, oficina y más ✏️📚</p>
            </div>
        </div>
    </header>

    <!-- ===== NAV ===== -->
    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link active fw-bold" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <%
            String _usr = (String) session.getAttribute("usuarioNombre");
        %>
        <% if (_usr != null) { %>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-bag-fill"></i> Productos 3D</a>
        <% } else { %>
        <a class="nav-link text-dark" href="login.jsp" title="Inicia sesión para ver productos">
            <i class="bi bi-bag-fill"></i> Productos 3D <i class="bi bi-lock-fill" style="font-size:0.7rem;color:#f5a623;"></i>
        </a>
        <% } %>
        <a class="nav-link text-dark" href="servicios.jsp"><i class="bi bi-gear-fill"></i> Servicios</a>
        <a class="nav-link text-dark" href="contacto.jsp"><i class="bi bi-envelope-fill"></i> Contacto</a>
        <a class="nav-link text-dark" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a>
    </nav>

    <!-- ===== CONTENT (Flexbox - Práctica 02) ===== -->
    <div class="content container py-4">
        <div class="row px-2">

            <!-- ===== SECTION (8 cols) ===== -->
            <section class="col-md-8">

                <!-- ARTÍCULO 1: Misión -->
                <article>
                    <h3 class="border-bottom pb-2"><i class="bi bi-star-fill text-warning"></i> Nuestra Misión</h3>
                    <p class="text-muted">
                        <strong>Papelería Online</strong> nació para ofrecer útiles escolares y de oficina de alta calidad
                        directamente a tu puerta. Con más de 500 productos disponibles, somos tu aliado en cada etapa de aprendizaje.
                    </p>
                </article>

                <!-- ARTÍCULO 2: Productos destacados (carrusel) -->
                <article class="mb-4">
                    <h4 class="mb-3"><i class="bi bi-bag-heart-fill text-primary"></i> Productos Destacados</h4>
                    <div class="row g-3">
                        <div class="col-6 col-md-3">
                            <div class="product-card">
                                <div class="emoji">✏️</div>
                                <h6>Lápices HB</h6>
                                <div class="price">$1.50</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="product-card">
                                <div class="emoji">📒</div>
                                <h6>Cuaderno 100h</h6>
                                <div class="price">$2.80</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="product-card">
                                <div class="emoji">🖊️</div>
                                <h6>Esfero Azul</h6>
                                <div class="price">$0.75</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="product-card">
                                <div class="emoji">📐</div>
                                <h6>Set Geométrico</h6>
                                <div class="price">$3.20</div>
                            </div>
                        </div>
                    </div>
                </article>

                <!-- ARTÍCULO 3: Vista 3D / Realidad Aumentada con Sketchfab -->
                <article class="mb-4">
                    <h4 class="mb-2">
                        <i class="bi bi-badge-ar-fill text-warning"></i> 
                        Vista 3D Interactiva
                        <span class="ar-badge">AR</span>
                    </h4>
                    <p class="text-muted small mb-2">
                        Explora nuestros productos en <strong>Realidad Aumentada</strong> con Sketchfab. 
                        Usa el botón <i class="bi bi-phone"></i> en móvil para ver en AR.
                    </p>
                    <div class="ar-frame">
                        <!-- Sketchfab embed - modelo de útiles escolares (público) -->
                        <div class="sketchfab-embed-wrapper">
                            <iframe 
                                title="School Supplies / Útiles Escolares 3D"
                                frameborder="0" 
                                allowfullscreen 
                                mozallowfullscreen="true" 
                                webkitallowfullscreen="true" 
                                allow="autoplay; fullscreen; xr-spatial-tracking" 
                                xr-spatial-tracking 
                                execution-while-out-of-viewport 
                                execution-while-not-rendered 
                                web-share 
                                src="https://sketchfab.com/models/f83dc8e2e3254a2ea2a7bf2aa11d24fd/embed?autostart=0&ui_theme=dark&ui_ar=1" 
                                width="100%" 
                                height="380"
                                style="border:0;">
                            </iframe>
                        </div>
                        <p class="text-center text-muted small mt-1 mb-1">
                            <i class="bi bi-info-circle"></i> 
                            Modelo 3D cortesía de <a href="https://sketchfab.com" target="_blank">Sketchfab</a> — 
                            Pulsa el ícono AR para ver en tu espacio real.
                        </p>
                    </div>
                </article>

                <!-- ARTÍCULO 4: Mapa Google Maps -->
                <article class="mb-4">
                    <h4 class="mb-2"><i class="bi bi-geo-alt-fill text-danger"></i> Nuestra Ubicación</h4>
                    <p class="text-muted small">Visítanos en nuestra tienda física o realiza tus pedidos en línea.</p>
                    <div class="map-frame">
                        <!-- 
                            INSTRUCCIÓN: Reemplaza el src con tu propia API de Google Maps Embed.
                            Obtén tu API key en: https://console.cloud.google.com/
                            Formato: https://www.google.com/maps/embed/v1/place?key=TU_API_KEY&q=Quito,Ecuador
                            
                            Por ahora usamos el embed estándar sin API key (funcional):
                        -->
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d15952.041935568357!2d-78.52495!3d-0.22984999999999998!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x91d59a4002427c9f%3A0x44b991e158ef5572!2sQuito%2C%20Ecuador!5e0!3m2!1ses!2sec!4v1700000000000!5m2!1ses!2sec"
                            width="100%" 
                            height="320" 
                            style="border:0;" 
                            allowfullscreen="" 
                            loading="lazy" 
                            referrerpolicy="no-referrer-when-downgrade">
                        </iframe>
                    </div>
                    <p class="text-muted small mt-1">
                        <i class="bi bi-pin-map"></i> Quito, Ecuador &nbsp;|&nbsp; 
                        <i class="bi bi-telephone"></i> +593 99 000 0000 &nbsp;|&nbsp; 
                        <i class="bi bi-envelope"></i> info@papeleria.com
                    </p>
                </article>

            </section><!-- /section -->

            <!-- ===== ASIDE (4 cols) ===== -->
            <aside class="col-md-4 mt-4 mt-md-0">

                <!-- Desarrolladores -->
                <div class="card p-3 border shadow-sm text-center bg-light mb-3">
                    <p class="fw-bold border-bottom pb-2 mb-3">
                        <i class="bi bi-code-slash"></i> Desarrolladores
                    </p>
                    <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank" class="text-decoration-none mb-3 d-block">
                        <img src="iconos/linkedin.png" alt="LinkedIn" width="48" class="mb-1">
                        <p class="text-dark fw-bold m-0 small">LinkedIn</p>
                    </a>
                    <hr>
                    <a href="https://github.com/laralemadanielalexander-star" target="_blank" class="text-decoration-none d-block mt-2">
                        <img src="iconos/github.png" alt="GitHub" width="48" class="mb-1">
                        <p class="text-dark fw-bold m-0 small">GitHub</p>
                    </a>
                </div>

                <!-- ¿No tienes cuenta? -->
                <div class="card p-3 text-center shadow-sm mb-3" style="border:2px solid #198754;">
                    <h6 class="fw-bold">¿Aún no tienes cuenta?</h6>
                    <p class="text-muted small">Regístrate gratis y accede a precios especiales.</p>
                    <a href="registro.jsp" class="btn btn-success w-100">
                        <i class="bi bi-person-plus-fill"></i> Registrar Nuevo Usuario
                    </a>
                </div>

                <!-- Categorías rápidas -->
                <div class="card p-3 shadow-sm mb-3">
                    <h6 class="fw-bold border-bottom pb-2"><i class="bi bi-grid-fill"></i> Categorías</h6>
                    <ul class="list-unstyled mb-0">
                        <li class="py-1"><a href="productos.jsp" class="text-decoration-none text-dark"><i class="bi bi-chevron-right text-warning"></i> ✏️ Escritura</a></li>
                        <li class="py-1"><a href="productos.jsp" class="text-decoration-none text-dark"><i class="bi bi-chevron-right text-warning"></i> 📒 Cuadernos</a></li>
                        <li class="py-1"><a href="productos.jsp" class="text-decoration-none text-dark"><i class="bi bi-chevron-right text-warning"></i> 📐 Geometría</a></li>
                        <li class="py-1"><a href="productos.jsp" class="text-decoration-none text-dark"><i class="bi bi-chevron-right text-warning"></i> 🖨️ Impresión</a></li>
                        <li class="py-1"><a href="productos.jsp" class="text-decoration-none text-dark"><i class="bi bi-chevron-right text-warning"></i> 🎒 Mochilas</a></li>
                    </ul>
                </div>

            </aside><!-- /aside -->

        </div>
    </div><!-- /content -->

    <!-- ===== FOOTER ===== -->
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
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online | Programación y Plataformas Web</p>
    </footer>

</main>

<!-- ===== MASCOTA VIRTUAL ===== -->
<div id="mascota-container">
    <div id="mascota-burbuja">✏️ ¡Hola! Soy Papeli.
Puedo ayudarte a encontrar tus útiles. ¡Explora nuestros productos!</div>
    <div id="mascota" onclick="mascotaHabla()">📚</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // ===== MASCOTA VIRTUAL =====
    const frases = [
        "✏️ ¡Hola! Soy Papeli.\n¿Buscas útiles escolares?",
        "📒 ¡Tenemos los mejores\ncuadernos para ti!",
        "🎒 ¡Regístrate y obtén\ndescuentos exclusivos!",
        "📐 ¿Necesitas geometría?\n¡Mira nuestros productos!",
        "🖊️ ¡Los mejores esferos\nde la ciudad están aquí!",
        "👋 ¡Visita nuestra\ntienda en Quito!"
    ];
    let fraseIdx = 0;

    function mascotaHabla() {
        const burbuja = document.getElementById('mascota-burbuja');
        burbuja.style.display = 'block';
        burbuja.textContent = frases[fraseIdx % frases.length];
        fraseIdx++;
        setTimeout(() => { burbuja.style.display = 'none'; }, 3500);
    }

    // Saludo automático al cargar
    setTimeout(mascotaHabla, 1500);
</script>

</body>
</html>
