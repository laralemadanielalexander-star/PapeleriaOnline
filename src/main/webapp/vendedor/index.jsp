<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Producto, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 3) {
        response.sendRedirect("../login.jsp"); return;
    }

    String accion = request.getParameter("accion");
    String msg = "", msgTipo = "success";

    // Vendedor puede: cambiar descuento y activar/desactivar productos
    if ("actualizar".equals(accion)) {
        Producto p = new Producto();
        p.setId(Integer.parseInt(request.getParameter("idPro")));
        p.setDescuento(Double.parseDouble(request.getParameter("descuento")));
        p.setActivo("1".equals(request.getParameter("activo")));
        String r = p.actualizarVendedor();
        msg = "ok".equals(r) ? "✅ Producto actualizado correctamente." : "❌ Error: " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    List<Producto> productos = Producto.listarTodos();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel Vendedor | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body{background:#f0f2f5;}
        .sidebar{min-height:100vh;background:linear-gradient(180deg,#155724,#0a3d1a);color:#fff;width:220px;position:fixed;top:0;left:0;padding-top:20px;z-index:100;}
        .sidebar .brand{font-size:1rem;font-weight:800;padding:0 16px 16px;border-bottom:1px solid #28a745;}
        .sidebar .brand span{color:#f5a623;}
        .sidebar a{display:block;color:#adb5bd;text-decoration:none;padding:10px 16px;transition:0.2s;font-size:0.9rem;}
        .sidebar a:hover,.sidebar a.active{background:#28a745;color:#fff;border-left:3px solid #f5a623;}
        .main-content{margin-left:220px;padding:28px;}
        .topbar{background:#fff;border-radius:10px;padding:14px 20px;margin-bottom:24px;box-shadow:0 2px 8px rgba(0,0,0,0.07);display:flex;justify-content:space-between;align-items:center;}
        .product-row td { vertical-align: middle; }
        .desc-badge { font-size: 0.8rem; }
    </style>
</head>
<body>
<div class="sidebar">
    <div class="brand">🏷️ Vendedor<span>Panel</span></div>
    <a href="index.jsp" class="active"><i class="bi bi-speedometer2 me-2"></i>Mis Productos</a>
    <a href="../index.jsp"><i class="bi bi-house-fill me-2"></i>Ver Tienda</a>
    <a href="../logout.jsp" class="text-danger mt-4"><i class="bi bi-box-arrow-right me-2"></i>Cerrar Sesión</a>
</div>

<div class="main-content">
    <div class="topbar">
        <div>
            <h5 class="mb-0 fw-bold"><i class="bi bi-tags-fill text-success"></i> Panel Vendedor</h5>
            <small class="text-muted">Gestiona descuentos y visibilidad de productos</small>
        </div>
        <div class="d-flex gap-2 align-items-center">
            <span class="badge bg-success">VENDEDOR</span>
            <span class="fw-bold"><i class="bi bi-person-circle"></i> <%= usrNombre %></span>
        </div>
    </div>

    <% if (!msg.isEmpty()) { %>
        <div class="alert alert-<%= msgTipo %> alert-dismissible fade show">
            <%= msg %> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <div class="alert alert-info small mb-3">
        <i class="bi bi-info-circle-fill"></i>
        <strong>Como vendedor puedes:</strong> aplicar descuentos (%) a los productos y activar o quitar productos del catálogo visible al cliente.
    </div>

    <div class="card shadow-sm" style="border-radius:12px; overflow:hidden;">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr><th>#</th><th>Producto</th><th>Precio base</th><th>Precio final</th><th>Descuento %</th><th>Stock</th><th>Visible</th><th>Guardar</th></tr>
                </thead>
                <tbody>
                <% for (Producto p : productos) { %>
                    <tr class="product-row <%= !p.isActivo() ? "table-secondary" : "" %>">
                        <td><%= p.getId() %></td>
                        <td><strong><%= p.getNombre() %></strong></td>
                        <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
                        <td>
                            <strong class="text-success">
                                $<%= String.format("%.2f", p.getPrecioFinal()) %>
                            </strong>
                            <% if (p.getDescuento() > 0) { %>
                                <span class="badge bg-danger ms-1 desc-badge">-<%= (int)p.getDescuento() %>%</span>
                            <% } %>
                        </td>
                        <td>
                            <!-- Formulario inline por producto -->
                            <form method="post" action="index.jsp" class="d-flex gap-2 align-items-center">
                                <input type="hidden" name="accion" value="actualizar">
                                <input type="hidden" name="idPro" value="<%= p.getId() %>">
                                <input type="number" name="descuento" value="<%= (int)p.getDescuento() %>"
                                       min="0" max="100" class="form-control form-control-sm" style="width:75px;">
                        </td>
                        <td><span class="badge <%= p.getStock() < 10 ? "bg-danger" : "bg-secondary" %>"><%= p.getStock() %></span></td>
                        <td>
                                <select name="activo" class="form-select form-select-sm" style="width:110px;">
                                    <option value="1" <%= p.isActivo() ? "selected" : "" %>>✅ Visible</option>
                                    <option value="0" <%= !p.isActivo() ? "selected" : "" %>>❌ Ocultar</option>
                                </select>
                        </td>
                        <td>
                                <button type="submit" class="btn btn-success btn-sm">
                                    <i class="bi bi-save-fill"></i> Guardar
                                </button>
                            </form>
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
