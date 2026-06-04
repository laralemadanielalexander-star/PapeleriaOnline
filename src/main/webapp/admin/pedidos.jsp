<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Pedido, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 1) {
        response.sendRedirect("../login.jsp"); return;
    }

    // Filtro por usuario opcional
    String filtroIdUs = request.getParameter("idUs");
    List<Pedido> pedidos;
    if (filtroIdUs != null && !filtroIdUs.isBlank()) {
        pedidos = Pedido.listarPorUsuario(Integer.parseInt(filtroIdUs));
    } else {
        pedidos = Pedido.listarTodos();
    }

    // Ver detalle de un pedido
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
    <title>Pedidos | Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body{background:#f0f2f5;}
        .sidebar{min-height:100vh;background:linear-gradient(180deg,#1a3a5c,#0d1f33);color:#fff;width:240px;position:fixed;top:0;left:0;padding-top:20px;z-index:100;}
        .sidebar .brand{font-size:1.1rem;font-weight:800;padding:0 20px 20px;border-bottom:1px solid #2c4f74;}
        .sidebar .brand span{color:#f5a623;}
        .sidebar a{display:block;color:#adb5bd;text-decoration:none;padding:10px 20px;transition:0.2s;font-size:0.92rem;}
        .sidebar a:hover,.sidebar a.active{background:#2c4f74;color:#fff;border-left:3px solid #f5a623;}
        .sidebar .section-label{font-size:0.7rem;text-transform:uppercase;color:#6c757d;padding:12px 20px 4px;letter-spacing:1px;}
        .main-content{margin-left:240px;padding:30px;}
        .topbar{background:#fff;border-radius:10px;padding:14px 20px;margin-bottom:24px;box-shadow:0 2px 8px rgba(0,0,0,0.07);display:flex;justify-content:space-between;align-items:center;}
    </style>
</head>
<body>
<div class="sidebar">
    <div class="brand">📚 Papelería<span>Admin</span></div>
    <div class="section-label">Principal</div>
    <a href="index.jsp"><i class="bi bi-speedometer2 me-2"></i>Dashboard</a>
    <div class="section-label">Gestión</div>
    <a href="productos.jsp"><i class="bi bi-box-seam me-2"></i>Productos</a>
    <a href="usuarios.jsp"><i class="bi bi-people-fill me-2"></i>Usuarios</a>
    <a href="vendedores.jsp"><i class="bi bi-person-badge-fill me-2"></i>Vendedores</a>
    <a href="pedidos.jsp" class="active"><i class="bi bi-receipt-cutoff me-2"></i>Pedidos</a>
    <div class="section-label">Acciones</div>
    <a href="../index.jsp"><i class="bi bi-house-fill me-2"></i>Ver Tienda</a>
    <a href="../logout.jsp" class="text-danger"><i class="bi bi-box-arrow-right me-2"></i>Cerrar Sesión</a>
</div>

<div class="main-content">
    <div class="topbar">
        <div>
            <h5 class="mb-0 fw-bold"><i class="bi bi-receipt-cutoff"></i> 
                <%= filtroIdUs != null ? "Pedidos del usuario #" + filtroIdUs : "Todos los Pedidos / Compras" %>
            </h5>
            <small class="text-muted">Historial completo de compras realizadas</small>
        </div>
        <div class="d-flex gap-2">
            <% if (filtroIdUs != null) { %>
                <a href="pedidos.jsp" class="btn btn-outline-secondary btn-sm">← Ver todos</a>
            <% } %>
            <span class="badge bg-danger">ADMIN: <%= usrNombre %></span>
        </div>
    </div>

    <!-- DETALLE DE UN PEDIDO -->
    <% if (!detalle.isEmpty()) { %>
    <div class="card mb-4 shadow-sm" style="border-left:4px solid #f5a623; border-radius:12px;">
        <div class="card-header bg-warning">
            <h6 class="mb-0 fw-bold">📋 Detalle del Pedido #<%= idPedDetalle %></h6>
        </div>
        <div class="card-body p-0">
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
                    <tr class="table-warning"><td colspan="4" class="text-end fw-bold">TOTAL:</td><td><strong>$<%= String.format("%.2f", totalDet) %></strong></td></tr>
                </tbody>
            </table>
        </div>
    </div>
    <% } %>

    <!-- TABLA PEDIDOS -->
    <div class="card shadow-sm" style="border-radius:12px; overflow:hidden;">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-dark">
                    <tr><th>#Pedido</th><th>Cliente</th><th>Correo</th><th>Total</th><th>Estado</th><th>Fecha</th><th>Acciones</th></tr>
                </thead>
                <tbody>
                <% if (pedidos.isEmpty()) { %>
                    <tr><td colspan="7" class="text-center text-muted py-4">No hay pedidos registrados.</td></tr>
                <% } %>
                <% for (Pedido p : pedidos) { %>
                    <tr>
                        <td><strong>#<%= p.getId() %></strong></td>
                        <td><%= p.getNombreUs() %></td>
                        <td><small><%= p.getCorreoUs() %></small></td>
                        <td><strong class="text-success">$<%= String.format("%.2f", p.getTotal()) %></strong></td>
                        <td>
                            <% String est = p.getEstado(); %>
                            <span class="badge <%= "ENTREGADO".equals(est)?"bg-success":"CANCELADO".equals(est)?"bg-danger":"bg-warning text-dark" %>">
                                <%= est %>
                            </span>
                        </td>
                        <td><small><%= p.getFecha() != null ? p.getFecha().toString().substring(0,16) : "-" %></small></td>
                        <td>
                            <a href="pedidos.jsp?verDetalle=<%= p.getId() %>" class="btn btn-info btn-sm text-white">
                                <i class="bi bi-eye-fill"></i> Ver
                            </a>
                            <a href="pedidos.jsp?idUs=<%= p.getIdUs() %>" class="btn btn-outline-primary btn-sm">
                                <i class="bi bi-person"></i> Del cliente
                            </a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
