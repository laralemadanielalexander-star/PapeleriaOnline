<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // ===== SOLO ADMINISTRADOR (id_per = 1) =====
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 1) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel | Papelería Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { background:#f0f2f5; }
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(180deg,#1a3a5c,#0d1f33);
            color:#fff;
            width: 240px;
            position: fixed;
            top:0; left:0;
            padding-top: 20px;
            z-index:100;
        }
        .sidebar .brand { font-size:1.1rem; font-weight:800; padding:0 20px 20px; border-bottom:1px solid #2c4f74; }
        .sidebar .brand span { color:#f5a623; }
        .sidebar a {
            display:block; color:#adb5bd; text-decoration:none;
            padding:10px 20px; transition:0.2s; font-size:0.92rem;
        }
        .sidebar a:hover, .sidebar a.active { background:#2c4f74; color:#fff; border-left:3px solid #f5a623; }
        .sidebar .section-label { font-size:0.7rem; text-transform:uppercase; color:#6c757d; padding:12px 20px 4px; letter-spacing:1px; }
        .main-content { margin-left:240px; padding:30px; }
        .topbar { background:#fff; border-radius:10px; padding:14px 20px; margin-bottom:24px; box-shadow:0 2px 8px rgba(0,0,0,0.07); display:flex; justify-content:space-between; align-items:center; }
        .stat-card { border-radius:14px; padding:22px; color:#fff; box-shadow:0 4px 15px rgba(0,0,0,0.12); }
        .stat-card .number { font-size:2rem; font-weight:800; }
        .stat-card .label  { font-size:0.85rem; opacity:0.85; }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="brand">📚 Papelería<span>Admin</span></div>

    <div class="section-label">Principal</div>
    <a href="index.jsp" class="active"><i class="bi bi-speedometer2 me-2"></i>Dashboard</a>

    <div class="section-label">Gestión</div>
    <a href="productos.jsp"><i class="bi bi-box-seam me-2"></i>Productos</a>
    <a href="usuarios.jsp"><i class="bi bi-people-fill me-2"></i>Usuarios</a>
    <a href="vendedores.jsp"><i class="bi bi-person-badge-fill me-2"></i>Vendedores</a>
    <a href="pedidos.jsp"><i class="bi bi-receipt-cutoff me-2"></i>Pedidos / Compras</a>

    <div class="section-label">Acciones</div>
    <a href="../index.jsp"><i class="bi bi-house-fill me-2"></i>Ver Tienda</a>
    <a href="../logout.jsp" class="text-danger"><i class="bi bi-box-arrow-right me-2"></i>Cerrar Sesión</a>
</div>

<!-- CONTENIDO PRINCIPAL -->
<div class="main-content">
    <div class="topbar">
        <div>
            <h5 class="mb-0 fw-bold">Dashboard</h5>
            <small class="text-muted">Panel de Administración</small>
        </div>
        <div class="d-flex align-items-center gap-3">
            <span class="badge bg-danger">ADMINISTRADOR</span>
            <span class="fw-bold"><i class="bi bi-person-circle"></i> <%= usrNombre %></span>
        </div>
    </div>

    <%
        // Estadísticas rápidas desde BD
        com.papeleria.datos.Conexion con = new com.papeleria.datos.Conexion();
        int totalUsuarios = 0, totalProductos = 0, totalPedidos = 0, totalVendedores = 0;
        double totalVentas = 0;
        try {
            java.sql.PreparedStatement ps;
            java.sql.ResultSet rs;

            ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM tb_usuario WHERE id_per=2");
            rs = ps.executeQuery(); rs.next(); totalUsuarios = rs.getInt(1); rs.close(); ps.close();

            ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM tb_usuario WHERE id_per=3");
            rs = ps.executeQuery(); rs.next(); totalVendedores = rs.getInt(1); rs.close(); ps.close();

            ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM tb_producto WHERE activo_pro=true");
            rs = ps.executeQuery(); rs.next(); totalProductos = rs.getInt(1); rs.close(); ps.close();

            ps = con.getConexion().prepareStatement("SELECT COUNT(*), COALESCE(SUM(total_ped),0) FROM tb_pedido");
            rs = ps.executeQuery(); rs.next(); totalPedidos = rs.getInt(1); totalVentas = rs.getDouble(2); rs.close(); ps.close();

            con.getConexion().close();
        } catch(Exception e) { out.print("<!-- BD: " + e.getMessage() + " -->"); }
    %>

    <!-- STAT CARDS -->
    <div class="row g-3 mb-4">
        <div class="col-md-3 col-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#1a3a5c,#2980b9);">
                <div class="number"><%= totalUsuarios %></div>
                <div class="label"><i class="bi bi-people-fill"></i> Clientes</div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#155724,#28a745);">
                <div class="number"><%= totalProductos %></div>
                <div class="label"><i class="bi bi-box-seam"></i> Productos activos</div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#7b3200,#f5a623);">
                <div class="number"><%= totalPedidos %></div>
                <div class="label"><i class="bi bi-receipt"></i> Pedidos totales</div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#4a0072,#9c27b0);">
                <div class="number">$<%= String.format("%.0f", totalVentas) %></div>
                <div class="label"><i class="bi bi-cash-stack"></i> Total ventas</div>
            </div>
        </div>
    </div>

    <!-- ACCESOS RÁPIDOS -->
    <div class="row g-3">
        <div class="col-md-4">
            <a href="productos.jsp" class="text-decoration-none">
                <div class="card shadow-sm p-4 text-center h-100" style="border-left:4px solid #f5a623; border-radius:12px;">
                    <div style="font-size:3rem;">📦</div>
                    <h5 class="fw-bold mt-2">Gestionar Productos</h5>
                    <p class="text-muted small">Crear, editar precio, stock, descuento, modelo 3D, activar/desactivar</p>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="usuarios.jsp" class="text-decoration-none">
                <div class="card shadow-sm p-4 text-center h-100" style="border-left:4px solid #2980b9; border-radius:12px;">
                    <div style="font-size:3rem;">👥</div>
                    <h5 class="fw-bold mt-2">Ver Usuarios</h5>
                    <p class="text-muted small">Ver clientes registrados, modificar datos, activar/desactivar cuentas</p>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="pedidos.jsp" class="text-decoration-none">
                <div class="card shadow-sm p-4 text-center h-100" style="border-left:4px solid #28a745; border-radius:12px;">
                    <div style="font-size:3rem;">🧾</div>
                    <h5 class="fw-bold mt-2">Ver Compras</h5>
                    <p class="text-muted small">Historial completo de todos los pedidos realizados por los clientes</p>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="vendedores.jsp" class="text-decoration-none">
                <div class="card shadow-sm p-4 text-center h-100" style="border-left:4px solid #9c27b0; border-radius:12px;">
                    <div style="font-size:3rem;">🏷️</div>
                    <h5 class="fw-bold mt-2">Vendedores</h5>
                    <p class="text-muted small">Crear nuevos vendedores y gestionar sus cuentas</p>
                </div>
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
