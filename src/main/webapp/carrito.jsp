<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Carrito, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    Integer usrId     = (Integer) session.getAttribute("usuarioId");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 2) {
        session.setAttribute("mensajeLogin", "Debes iniciar sesión como cliente para ver tu carrito.");
        response.sendRedirect("login.jsp"); return;
    }

    String accion = request.getParameter("accion");
    String msg = "", msgTipo = "success";

    // Agregar producto
    if ("agregar".equals(accion)) {
        int idPro = Integer.parseInt(request.getParameter("idPro"));
        int cant  = 1;
        try { cant = Integer.parseInt(request.getParameter("cantidad")); } catch(Exception e) {}
        String r = Carrito.agregar(usrId, idPro, cant);
        msg = "ok".equals(r) ? "✅ Producto agregado al carrito." : "❌ Error: " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    // Eliminar item
    if ("eliminar".equals(accion)) {
        String r = Carrito.eliminar(Integer.parseInt(request.getParameter("idCar")));
        msg = "ok".equals(r) ? "🗑️ Producto eliminado del carrito." : "❌ " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    // Confirmar pedido
    if ("confirmar".equals(accion)) {
        String r = Carrito.confirmarPedido(usrId);
        if (r.startsWith("ok:")) {
            msg = "🎉 ¡Pedido #" + r.substring(3) + " confirmado con éxito! Gracias por tu compra.";
        } else if ("Carrito vacío".equals(r)) {
            msg = "⚠️ Tu carrito está vacío."; msgTipo = "warning";
        } else {
            msg = "❌ Error al confirmar: " + r; msgTipo = "danger";
        }
    }

    List<Carrito> items = Carrito.listarPorUsuario(usrId);
    double total = 0;
    for (Carrito c : items) total += c.getSubtotal();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi Carrito | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="css/estilos.css" rel="stylesheet"/>
</head>
<body class="bg-light">

<main class="container bg-white shadow-sm p-0 my-4 border rounded">

    <header class="text-white py-3 px-4" style="background:linear-gradient(135deg,#1a3a5c,#2980b9);">
        <div class="d-flex align-items-center gap-3">
            <img src="imagenes/logo.png" width="70" class="rounded bg-white p-1">
            <div>
                <h1 class="h4 fw-bold m-0">Papelería Online</h1>
                <small class="opacity-75">🛒 Mi Carrito de Compras</small>
            </div>
        </div>
    </header>

    <div class="user-bar d-flex justify-content-between align-items-center px-4 py-2" style="background:linear-gradient(90deg,#1a3a5c,#2980b9);color:#fff;font-size:0.9rem;">
        <span><i class="bi bi-person-check-fill"></i> <%= usrNombre %> <span class="badge ms-1" style="background:#f5a623;color:#1a3a5c;">CLIENTE</span></span>
        <a href="logout.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i> Salir</a>
    </div>

    <nav class="nav border-bottom py-2 bg-light px-4" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-badge-3d-fill"></i> Productos 3D</a>
        <a class="nav-link active fw-bold" href="carrito.jsp">
            <i class="bi bi-cart-fill"></i> Mi Carrito
            <% if (!items.isEmpty()) { %>
                <span class="badge bg-danger ms-1"><%= items.size() %></span>
            <% } %>
        </a>
        <a class="nav-link text-dark" href="mis-pedidos.jsp"><i class="bi bi-receipt"></i> Mis Pedidos</a>
    </nav>

    <div class="container py-4 px-4">

        <% if (!msg.isEmpty()) { %>
            <div class="alert alert-<%= msgTipo %> alert-dismissible fade show">
                <%= msg %> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="row g-4">
            <div class="col-md-8">
                <h4 class="fw-bold mb-3"><i class="bi bi-cart3"></i> Productos en tu carrito</h4>

                <% if (items.isEmpty()) { %>
                    <div class="text-center py-5">
                        <div style="font-size:5rem;">🛒</div>
                        <h5 class="text-muted">Tu carrito está vacío</h5>
                        <a href="productos.jsp" class="btn btn-primary mt-2">
                            <i class="bi bi-bag-fill"></i> Ir a comprar
                        </a>
                    </div>
                <% } %>

                <% for (Carrito item : items) { %>
                    <div class="card mb-3 shadow-sm" style="border-radius:12px;">
                        <div class="card-body d-flex align-items-center gap-3">
                            <!-- Mini preview 3D -->
                            <div style="width:90px;height:80px;border-radius:8px;overflow:hidden;flex-shrink:0;background:#f0f4f8;">
                                <% if (item.getSketchfabId() != null && !item.getSketchfabId().isBlank()) { %>
                                <iframe
                                    src="https://sketchfab.com/models/<%= item.getSketchfabId() %>/embed?autostart=0&ui_theme=dark&ui_controls=0&ui_infos=0&ui_watermark=0&ui_ar=0"
                                    width="90" height="80" style="border:0;" title="3D"></iframe>
                                <% } else { %>
                                    <div class="d-flex align-items-center justify-content-center h-100" style="font-size:2.5rem;">📦</div>
                                <% } %>
                            </div>

                            <div class="flex-grow-1">
                                <h6 class="fw-bold mb-1"><%= item.getNombrePro() %></h6>
                                <div class="text-muted small">
                                    Precio: $<%= String.format("%.2f", item.getPrecio()) %>
                                    <% if (item.getDescuento() > 0) { %>
                                        <span class="badge bg-danger ms-1">-<%= (int)item.getDescuento() %>%</span>
                                    <% } %>
                                </div>
                                <div>Precio final: <strong class="text-success">$<%= String.format("%.2f", item.getPrecioFinal()) %></strong></div>
                                <div class="text-muted small">Cantidad: <%= item.getCantidad() %></div>
                            </div>

                            <div class="text-end">
                                <div class="fs-5 fw-bold text-primary">$<%= String.format("%.2f", item.getSubtotal()) %></div>
                                <a href="carrito.jsp?accion=eliminar&idCar=<%= item.getId() %>"
                                   class="btn btn-outline-danger btn-sm mt-2"
                                   onclick="return confirm('¿Eliminar este producto?')">
                                    <i class="bi bi-trash-fill"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

            <!-- RESUMEN -->
            <div class="col-md-4">
                <div class="card shadow-sm p-4" style="border-radius:14px; border:2px solid #1a3a5c; position:sticky; top:20px;">
                    <h5 class="fw-bold border-bottom pb-2 mb-3">📋 Resumen del Pedido</h5>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Productos (<%= items.size() %>)</span>
                        <span>$<%= String.format("%.2f", total) %></span>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Envío</span>
                        <span class="text-success"><%= total >= 15 ? "GRATIS" : "$2.00" %></span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between fw-bold fs-5 mb-3">
                        <span>Total</span>
                        <span class="text-primary">$<%= String.format("%.2f", total < 15 && !items.isEmpty() ? total + 2 : total) %></span>
                    </div>
                    <% if (!items.isEmpty()) { %>
                        <form method="post" action="carrito.jsp">
                            <input type="hidden" name="accion" value="confirmar">
                            <button type="submit" class="btn btn-success w-100 py-2"
                                onclick="return confirm('¿Confirmar tu pedido?')">
                                <i class="bi bi-check-circle-fill"></i> Confirmar Pedido
                            </button>
                        </form>
                    <% } %>
                    <a href="productos.jsp" class="btn btn-outline-primary w-100 mt-2">
                        <i class="bi bi-bag-fill"></i> Seguir comprando
                    </a>
                    <% if (total < 15 && !items.isEmpty()) { %>
                        <div class="alert alert-info small mt-3 mb-0">
                            <i class="bi bi-truck"></i> Agrega $<%= String.format("%.2f", 15 - total) %> más para envío gratis.
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-3">
        <ul class="list-inline mb-2">
            <li class="list-inline-item mx-1"><a href="https://www.facebook.com/daniel.lara.536538" target="_blank"><img src="iconos/facebook.png" width="28"></a></li>
            <li class="list-inline-item mx-1"><a href="https://www.instagram.com/daniel_alexander.11/" target="_blank"><img src="iconos/instagram.png" width="28"></a></li>
            <li class="list-inline-item mx-1"><a href="https://www.tiktok.com/@daniel038786" target="_blank"><img src="iconos/tik-tok.png" width="28"></a></li>
            <li class="list-inline-item mx-1"><a href="https://www.linkedin.com/in/daniel-alexander-lara-lema-03a8363a6/" target="_blank"><img src="iconos/linkedin.png" width="28"></a></li>
            <li class="list-inline-item mx-1"><a href="https://github.com/laralemadanielalexander-star" target="_blank"><img src="iconos/github.png" width="28"></a></li>
        </ul>
        <p class="m-0 small text-secondary">&copy; 2026 Papelería Online</p>
    </footer>
</main>

<!-- MASCOTA -->
<div id="mascota-container" style="position:fixed;bottom:20px;right:20px;z-index:9999;cursor:pointer;">
    <div id="mascota-burbuja" style="display:none;position:absolute;bottom:88px;right:0;background:#fff;border:2px solid #f5a623;border-radius:14px 14px 0 14px;padding:10px 14px;font-size:13px;max-width:190px;box-shadow:0 4px 12px rgba(0,0,0,0.15);">🛒 ¡Revisa tu carrito\nantes de confirmar!</div>
    <div onclick="document.getElementById('mascota-burbuja').style.display='block';setTimeout(()=>document.getElementById('mascota-burbuja').style.display='none',3000)"
         style="width:70px;height:70px;background:linear-gradient(135deg,#f5a623,#e67e22);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:2rem;box-shadow:0 4px 15px rgba(0,0,0,0.25);animation:bounce 2s infinite;">📚</div>
</div>
<style>@keyframes bounce{0%,100%{transform:translateY(0)}50%{transform:translateY(-8px)}}</style>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
