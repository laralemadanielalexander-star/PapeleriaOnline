<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Pedido, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    Integer usrId     = (Integer) session.getAttribute("usuarioId");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 2) {
        session.setAttribute("mensajeLogin", "Debes iniciar sesión para ver tus pedidos.");
        response.sendRedirect("login.jsp"); return;
    }

    List<Pedido> pedidos = Pedido.listarPorUsuario(usrId);

    String verDetalle = request.getParameter("verDetalle");
    List<Map<String,String>> detalle = new ArrayList<>();
    int idPedDetalle = 0;
    if (verDetalle != null) {
        idPedDetalle = Integer.parseInt(verDetalle);
        detalle = Pedido.detalle(idPedDetalle);
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis Pedidos | Papelería Online</title>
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
                <small class="opacity-75">🧾 Mis Pedidos</small>
            </div>
        </div>
    </header>

    <div class="d-flex justify-content-between align-items-center px-4 py-2" style="background:linear-gradient(90deg,#1a3a5c,#2980b9);color:#fff;font-size:0.9rem;">
        <span><i class="bi bi-person-check-fill"></i> <%= usrNombre %> <span class="badge ms-1" style="background:#f5a623;color:#1a3a5c;">CLIENTE</span></span>
        <a href="logout.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i> Salir</a>
    </div>

    <nav class="nav border-bottom py-2 bg-light px-4" style="border-bottom:3px solid #f5a623 !important;">
        <a class="nav-link text-dark" href="index.jsp"><i class="bi bi-house-fill"></i> Inicio</a>
        <a class="nav-link text-dark" href="productos.jsp"><i class="bi bi-badge-3d-fill"></i> Productos 3D</a>
        <a class="nav-link text-dark" href="carrito.jsp"><i class="bi bi-cart-fill"></i> Mi Carrito</a>
        <a class="nav-link active fw-bold" href="mis-pedidos.jsp"><i class="bi bi-receipt"></i> Mis Pedidos</a>
    </nav>

    <div class="container py-4 px-4">
        <h4 class="fw-bold mb-3"><i class="bi bi-receipt-cutoff text-primary"></i> Historial de Compras</h4>

        <% if (!detalle.isEmpty()) { %>
        <div class="card mb-4 shadow-sm" style="border-left:4px solid #f5a623;border-radius:12px;">
            <div class="card-header" style="background:#f5a623;">
                <h6 class="mb-0 fw-bold">📋 Detalle del Pedido #<%= idPedDetalle %></h6>
            </div>
            <div class="table-responsive">
                <table class="table table-sm mb-0">
                    <thead class="table-light"><tr><th>Producto</th><th>Cant.</th><th>Precio</th><th>Desc.</th><th>Subtotal</th></tr></thead>
                    <tbody>
                    <% double totalDet = 0; for (Map<String,String> d : detalle) {
                           double sub = Double.parseDouble(d.get("subtotal")); totalDet += sub; %>
                        <tr>
                            <td><%= d.get("nombre") %></td>
                            <td><%= d.get("cantidad") %></td>
                            <td>$<%= d.get("precio") %></td>
                            <td><%= d.get("descuento") %></td>
                            <td><strong>$<%= d.get("subtotal") %></strong></td>
                        </tr>
                    <% } %>
                        <tr class="table-warning"><td colspan="4" class="text-end fw-bold">TOTAL PAGADO:</td><td><strong>$<%= String.format("%.2f", totalDet) %></strong></td></tr>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>

        <% if (pedidos.isEmpty()) { %>
            <div class="text-center py-5">
                <div style="font-size:5rem;">🧾</div>
                <h5 class="text-muted">Aún no tienes pedidos</h5>
                <a href="productos.jsp" class="btn btn-primary mt-2">
                    <i class="bi bi-bag-fill"></i> Ir a comprar
                </a>
            </div>
        <% } else { %>
        <div class="card shadow-sm" style="border-radius:12px; overflow:hidden;">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead class="table-dark">
                        <tr><th>#Pedido</th><th>Total</th><th>Estado</th><th>Fecha</th><th>Acciones</th></tr>
                    </thead>
                    <tbody>
                    <% for (Pedido p : pedidos) { %>
                        <tr>
                            <td><strong>#<%= p.getId() %></strong></td>
                            <td><strong class="text-success">$<%= String.format("%.2f", p.getTotal()) %></strong></td>
                            <td>
                                <% String est = p.getEstado(); %>
                                <span class="badge <%= "ENTREGADO".equals(est)?"bg-success":"CANCELADO".equals(est)?"bg-danger":"bg-warning text-dark" %>">
                                    <%= est %>
                                </span>
                            </td>
                            <td><small><%= p.getFecha() != null ? p.getFecha().toString().substring(0,16) : "-" %></small></td>
                            <td>
                                <a href="mis-pedidos.jsp?verDetalle=<%= p.getId() %>" class="btn btn-info btn-sm text-white">
                                    <i class="bi bi-eye-fill"></i> Ver detalle
                                </a>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
