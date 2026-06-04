<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Producto, java.util.*" %>
<%
    String usuarioNombre = (String) session.getAttribute("usuarioNombre");
    Integer usuarioPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usuarioNombre == null) {
        session.setAttribute("mensajeLogin", "Debes iniciar sesión para ver los productos.");
        response.sendRedirect("login.jsp");
        return;
    }
    List<Producto> dbProductos = Producto.listarActivos();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Productos 3D | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet"/>

    <!-- AGREGADO: Model Viewer de Google para archivos .glb locales -->
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/3.3.0/model-viewer.min.js"></script>

    <style>
        .product-card-3d { border:1px solid #dee2e6; border-radius:14px; overflow:hidden; background:#fff; transition:transform .25s,box-shadow .25s; display:flex; flex-direction:column; height:100%; }
        .product-card-3d:hover { transform:translateY(-6px); box-shadow:0 12px 28px rgba(0,0,0,0.15); }

        /* AGREGADO: estilos para model-viewer */
        model-viewer { width:100%; height:220px; background:linear-gradient(135deg,#f0f4f8,#e2eaf2); --poster-color:transparent; }

        .product-info { padding:12px 14px 14px; border-top:2px solid #f5a623; flex:1; display:flex; flex-direction:column; }
        .product-info h6 { font-weight:700; margin:0 0 4px; font-size:.95rem; }
        .price-final { color:#1a3a5c; font-weight:800; font-size:1.1rem; }
        .price-original { text-decoration:line-through; color:#6c757d; font-size:.8rem; }
        .user-bar { background:linear-gradient(90deg,#1a3a5c,#2980b9); color:#fff; padding:8px 20px; font-size:.9rem; }
    </style>
</head>
<body class="bg-light">
<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <header class="text-white py-4 px-5" style="background:linear-gradient(135deg,#1a3a5c 0%,#2980b9 100%);">
        <div class="row align-items-center">
            <div class="col-auto"><img src="imagenes/logo.png" alt="Logo" width="85" class="rounded bg-white p-1"></div>
            <div class="col text-start">
                <h1 class="display-6 fw-bold m-0">Papelería Online</h1>
                <h2 class="h5 m-0" style="color:#f5a623;">Catálogo 3D de Productos</h2>
            </div>
        </div>
    </header>

    <div class="user-bar d-flex justify-content-between align-items-center">
        <span><i class="bi bi-person-check-fill"></i> <strong><%= usuarioNombre %></strong>
            <span class="badge ms-1" style="background:#f5a623;color:#1a3a5c;">
                <%= usuarioPerfil==1?"ADMIN":usuarioPerfil==3?"VENDEDOR":"CLIENTE" %>
            </span>
        </span>
        <a href="logout.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i> Cerrar Sesión</a>
    </div>

    <nav class="nav border-bottom py-2 bg-light px-5" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link active fw-bold" href="productos.jsp"><i class="bi bi-badge-3d-fill"></i> Productos 3D</a>
        <% if (usuarioPerfil != null && usuarioPerfil == 2) { %>
        <a class="nav-link text-dark" href="carrito.jsp"><i class="bi bi-cart-fill"></i> Mi Carrito</a>
        <a class="nav-link text-dark" href="mis-pedidos.jsp"><i class="bi bi-receipt"></i> Mis Pedidos</a>
        <% } %>
        <% if (usuarioPerfil != null && usuarioPerfil == 1) { %>
        <a class="nav-link text-dark" href="admin/index.jsp"><i class="bi bi-gear-fill"></i> Panel Admin</a>
        <% } %>
        <% if (usuarioPerfil != null && usuarioPerfil == 3) { %>
        <a class="nav-link text-dark" href="vendedor/index.jsp"><i class="bi bi-tags-fill"></i> Panel Vendedor</a>
        <% } %>
        <a class="nav-link text-danger" href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Salir</a>
    </nav>

    <div class="content container py-4">
        <div class="row px-2">
            <section class="col-md-9">
                <div class="d-flex align-items-center mb-3">
                    <h3 class="mb-0"><i class="bi bi-badge-3d-fill text-primary"></i> Productos en 3D
                        <span style="background:#f5a623;color:#fff;font-size:10px;font-weight:bold;padding:2px 7px;border-radius:10px;margin-left:5px;">AR</span>
                    </h3>
                    <span class="ms-3 text-muted small"><i class="bi bi-info-circle"></i> Gira con el mouse · AR en móvil</span>
                </div>

                <div class="row g-4">
                <% for (Producto p : dbProductos) {
                       boolean tieneDesc = p.getDescuento() > 0;
                       String glbPath = p.getGlbPath(); // AGREGADO: usa método de Producto.java
                %>
                    <div class="col-md-4 col-6">
                        <div class="product-card-3d">

                            <!-- CAMBIADO: model-viewer con archivo .glb local -->
                            <% if (!glbPath.isEmpty()) { %>
                            <model-viewer
                                src="<%= glbPath %>"
                                alt="<%= p.getNombre() %>"
                                auto-rotate
                                camera-controls
                                ar
                                ar-modes="webxr scene-viewer quick-look"
                                shadow-intensity="1"
                                environment-image="neutral"
                                loading="lazy"
                                style="width:100%;height:220px;">
                                <button slot="ar-button"
                                    style="background:#f5a623;color:#fff;border:none;
                                           border-radius:6px;padding:5px 10px;
                                           position:absolute;bottom:10px;right:10px;
                                           font-size:11px;font-weight:bold;cursor:pointer;">
                                    📱 Ver en AR
                                </button>
                            </model-viewer>
                            <% } else { %>
                            <div style="height:220px;display:flex;align-items:center;justify-content:center;background:#f0f4f8;font-size:4rem;">📦</div>
                            <% } %>

                            <div class="product-info">
                                <span class="badge bg-secondary mb-1" style="font-size:10px;width:fit-content;">Cat.<%= p.getIdCat() %></span>
                                <h6><%= p.getNombre() %></h6>

                                <% if (tieneDesc) { %>
                                    <div class="price-original">$<%= String.format("%.2f", p.getPrecio()) %></div>
                                    <div class="price-final">$<%= String.format("%.2f", p.getPrecioFinal()) %>
                                        <span class="badge bg-danger ms-1" style="font-size:10px;">-<%= (int)p.getDescuento() %>%</span>
                                    </div>
                                <% } else { %>
                                    <div class="price-final">$<%= String.format("%.2f", p.getPrecio()) %></div>
                                <% } %>

                                <small class="text-muted">Stock: <%= p.getStock() %></small>

                                <div class="mt-auto pt-2">
                                <% if (usuarioPerfil != null && usuarioPerfil == 2) { %>
                                    <form method="post" action="carrito.jsp">
                                        <input type="hidden" name="accion" value="agregar">
                                        <input type="hidden" name="idPro" value="<%= p.getId() %>">
                                        <input type="hidden" name="cantidad" value="1">
                                        <button type="submit" class="btn btn-primary btn-sm w-100"
                                            <%= p.getStock() <= 0 ? "disabled" : "" %>>
                                            <i class="bi bi-cart-plus-fill"></i>
                                            <%= p.getStock() <= 0 ? "Sin stock" : "Agregar al carrito" %>
                                        </button>
                                    </form>
                                <% } else { %>
                                    <button class="btn btn-secondary btn-sm w-100" disabled>
                                        <i class="bi bi-eye"></i> Solo visualización
                                    </button>
                                <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
                </div>

                <div class="alert alert-light border mt-4 small text-muted">
                    <i class="bi bi-badge-3d-fill text-warning"></i>
                    <strong>Modelos 3D locales:</strong> Gira cada producto con clic+arrastre. En móvil toca <strong>Ver en AR</strong> para verlo en tu espacio real.
                </div>
            </section>

            <aside class="col-md-3 mt-4 mt-md-0">
                <% if (usuarioPerfil != null && usuarioPerfil == 2) { %>
                <div class="card p-3 mb-3 shadow-sm text-center" style="border:2px solid #1a3a5c;">
                    <i class="bi bi-cart3 text-primary fs-2"></i>
                    <p class="fw-bold mt-2 mb-0">Mi Carrito</p>
                    <a href="carrito.jsp" class="btn btn-primary btn-sm mt-2 w-100">
                        <i class="bi bi-cart-fill"></i> Ver carrito
                    </a>
                    <a href="mis-pedidos.jsp" class="btn btn-outline-primary btn-sm mt-1 w-100">
                        <i class="bi bi-receipt"></i> Mis pedidos
                    </a>
                </div>
                <% } %>

                <div class="card p-3 shadow-sm mb-3">
                    <h6 class="fw-bold border-bottom pb-2"><i class="bi bi-grid-fill"></i> Categorías</h6>
                    <ul class="list-unstyled mb-0 small">
                        <li class="py-1">✏️ Escritura</li>
                        <li class="py-1">📒 Cuadernos</li>
                        <li class="py-1">📐 Geometría</li>
                        <li class="py-1">🎒 Mochilas</li>
                        <li class="py-1">🖨️ Impresión</li>
                        <li class="py-1">🖍️ Arte</li>
                    </ul>
                </div>

                <div class="card p-3 shadow-sm text-center">
                    <p class="fw-bold border-bottom pb-2 mb-3 small">Desarrolladores</p>
                    <a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank" class="text-decoration-none d-block mb-2">
                        <img src="iconos/linkedin.png" width="38"><small class="d-block text-dark">LinkedIn</small>
                    </a>
                    <hr class="my-2">
                    <a href="https://github.com/laralemadanielalexander-star" target="_blank" class="text-decoration-none d-block">
                        <img src="iconos/github.png" width="38"><small class="d-block text-dark">GitHub</small>
                    </a>
                </div>
            </aside>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4">
        <ul class="list-inline mb-3">
            <li class="list-inline-item mx-2"><a href="https://www.facebook.com/daniel.lara.536538" target="_blank"><img src="iconos/facebook.png" width="30"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.instagram.com/daniel_alexander.11/" target="_blank"><img src="iconos/instagram.png" width="30"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.tiktok.com/@daniel038786" target="_blank"><img src="iconos/tik-tok.png" width="30"></a></li>
            <li class="list-inline-item mx-2"><a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank"><img src="iconos/linkedin.png" width="30"></a></li>
            <li class="list-inline-item mx-2"><a href="https://github.com/laralemadanielalexander-star" target="_blank"><img src="iconos/github.png" width="30"></a></li>
        </ul>
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>
</main>

<!-- MASCOTA -->
<div id="mascota-container" style="position:fixed;bottom:20px;right:20px;z-index:9999;cursor:pointer;">
    <div id="mb" style="display:none;position:absolute;bottom:88px;right:0;background:#fff;border:2px solid #f5a623;border-radius:14px 14px 0 14px;padding:10px 14px;font-size:13px;max-width:190px;box-shadow:0 4px 12px rgba(0,0,0,0.15);white-space:pre-line;"></div>
    <div onclick="mascotaHabla()" style="width:70px;height:70px;background:linear-gradient(135deg,#f5a623,#e67e22);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:2rem;box-shadow:0 4px 15px rgba(0,0,0,0.25);animation:bounce 2s infinite;">📚</div>
</div>
<style>@keyframes bounce{0%,100%{transform:translateY(0)}50%{transform:translateY(-8px)}}</style>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
const frases=["🥽 ¡Gira los modelos\ncon el mouse!","📱 En móvil toca AR\npara verlos en tu cuarto.","🛒 ¡Agrega productos\nal carrito!","✨ Todos los modelos\nson interactivos."];
let idx=0;
function mascotaHabla(){const b=document.getElementById('mb');b.style.display='block';b.textContent=frases[idx%frases.length];idx++;setTimeout(()=>b.style.display='none',3500);}
setTimeout(mascotaHabla,1200);
</script>
</body>
</html>