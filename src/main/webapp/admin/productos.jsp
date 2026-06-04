<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.negocio.Producto, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 1) {
        response.sendRedirect("../login.jsp"); return;
    }

    String accion = request.getParameter("accion");
    String msg = "", msgTipo = "success";

    // ===== GUARDAR NUEVO =====
    if ("nuevo".equals(accion)) {
        Producto p = new Producto();
        p.setIdCat(Integer.parseInt(request.getParameter("idCat")));
        p.setNombre(request.getParameter("nombre"));
        p.setPrecio(Double.parseDouble(request.getParameter("precio")));
        p.setStock(Integer.parseInt(request.getParameter("stock")));
        p.setDescuento(Double.parseDouble(request.getParameter("descuento")));
        p.setSketchfabId(request.getParameter("sketchfabId"));
        String r = p.insertar();
        msg = "ok".equals(r) ? "✅ Producto creado correctamente." : "❌ Error: " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    // ===== GUARDAR EDICIÓN =====
    if ("editar".equals(accion)) {
        Producto p = new Producto();
        p.setId(Integer.parseInt(request.getParameter("idPro")));
        p.setIdCat(Integer.parseInt(request.getParameter("idCat")));
        p.setNombre(request.getParameter("nombre"));
        p.setPrecio(Double.parseDouble(request.getParameter("precio")));
        p.setStock(Integer.parseInt(request.getParameter("stock")));
        p.setDescuento(Double.parseDouble(request.getParameter("descuento")));
        p.setSketchfabId(request.getParameter("sketchfabId"));
        p.setActivo("1".equals(request.getParameter("activo")));
        String r = p.actualizar();
        msg = "ok".equals(r) ? "✅ Producto actualizado." : "❌ Error: " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    List<Producto> lista = Producto.listarTodos();

    // Categorías
    List<String[]> cats = new ArrayList<>();
    com.papeleria.datos.Conexion conCat = new com.papeleria.datos.Conexion();
    try {
        java.sql.PreparedStatement ps = conCat.getConexion().prepareStatement("SELECT id_cat,nombre_cat FROM tb_categoria ORDER BY id_cat");
        java.sql.ResultSet rs = ps.executeQuery();
        while(rs.next()) cats.add(new String[]{rs.getString(1), rs.getString(2)});
        rs.close(); ps.close(); conCat.getConexion().close();
    } catch(Exception e) {}
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Productos | Admin</title>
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
        .badge-cat{font-size:11px;}
    </style>
</head>
<body>
<div class="sidebar">
    <div class="brand">📚 Papelería<span>Admin</span></div>
    <div class="section-label">Principal</div>
    <a href="index.jsp"><i class="bi bi-speedometer2 me-2"></i>Dashboard</a>
    <div class="section-label">Gestión</div>
    <a href="productos.jsp" class="active"><i class="bi bi-box-seam me-2"></i>Productos</a>
    <a href="usuarios.jsp"><i class="bi bi-people-fill me-2"></i>Usuarios</a>
    <a href="vendedores.jsp"><i class="bi bi-person-badge-fill me-2"></i>Vendedores</a>
    <a href="pedidos.jsp"><i class="bi bi-receipt-cutoff me-2"></i>Pedidos</a>
    <div class="section-label">Acciones</div>
    <a href="../index.jsp"><i class="bi bi-house-fill me-2"></i>Ver Tienda</a>
    <a href="../logout.jsp" class="text-danger"><i class="bi bi-box-arrow-right me-2"></i>Cerrar Sesión</a>
</div>

<div class="main-content">
    <div class="topbar">
        <div><h5 class="mb-0 fw-bold"><i class="bi bi-box-seam"></i> Gestión de Productos</h5><small class="text-muted">Crear, editar, activar/desactivar</small></div>
        <div class="d-flex gap-2 align-items-center">
            <span class="badge bg-danger">ADMIN</span>
            <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevo">
                <i class="bi bi-plus-circle-fill"></i> Nuevo Producto
            </button>
        </div>
    </div>

    <% if (!msg.isEmpty()) { %>
        <div class="alert alert-<%= msgTipo %> alert-dismissible fade show">
            <%= msg %> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <div class="card shadow-sm" style="border-radius:12px; overflow:hidden;">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>#</th><th>Nombre</th><th>Categoría</th>
                        <th>Precio</th><th>Stock</th><th>Descuento</th>
                        <th>Sketchfab ID</th><th>Estado</th><th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Producto p : lista) { %>
                    <tr class="<%= !p.isActivo() ? "table-secondary" : "" %>">
                        <td><%= p.getId() %></td>
                        <td><strong><%= p.getNombre() %></strong></td>
                        <td><span class="badge bg-secondary badge-cat">Cat.<%= p.getIdCat() %></span></td>
                        <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
                        <td>
                            <span class="badge <%= p.getStock() < 10 ? "bg-danger" : "bg-success" %>">
                                <%= p.getStock() %>
                            </span>
                        </td>
                        <td><%= (int)p.getDescuento() %>%</td>
                        <td><small class="text-muted text-truncate d-block" style="max-width:100px;"><%= p.getSketchfabId() != null ? p.getSketchfabId() : "-" %></small></td>
                        <td>
                            <% if (p.isActivo()) { %>
                                <span class="badge bg-success">Activo</span>
                            <% } else { %>
                                <span class="badge bg-secondary">Inactivo</span>
                            <% } %>
                        </td>
                        <td>
                            <button class="btn btn-warning btn-sm" title="Editar"
                                onclick="abrirEditar(<%= p.getId() %>,'<%= p.getNombre().replace("'","\\'") %>',<%= p.getIdCat() %>,<%= p.getPrecio() %>,<%= p.getStock() %>,<%= p.getDescuento() %>,'<%= p.getSketchfabId() != null ? p.getSketchfabId() : "" %>',<%= p.isActivo() ? 1 : 0 %>)">
                                <i class="bi bi-pencil-fill"></i>
                            </button>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- MODAL NUEVO -->
<div class="modal fade" id="modalNuevo" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title"><i class="bi bi-plus-circle-fill"></i> Nuevo Producto</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="productos.jsp">
                <input type="hidden" name="accion" value="nuevo">
                <div class="modal-body row g-3">
                    <div class="col-md-8">
                        <label class="form-label fw-bold">Nombre del Producto</label>
                        <input type="text" name="nombre" class="form-control" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Categoría</label>
                        <select name="idCat" class="form-select">
                            <% for (String[] c : cats) { %>
                                <option value="<%= c[0] %>"><%= c[1] %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Precio ($)</label>
                        <input type="number" name="precio" class="form-control" step="0.01" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Stock</label>
                        <input type="number" name="stock" class="form-control" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Descuento (%)</label>
                        <input type="number" name="descuento" class="form-control" step="0.01" min="0" max="100" value="0">
                    </div>
                    <div class="col-12">
                        <label class="form-label fw-bold">Sketchfab Model ID <small class="text-muted">(ID del modelo 3D)</small></label>
                        <input type="text" name="sketchfabId" class="form-control" placeholder="ej: d9caf2b0618f4c82aaef0ef35c40dc5e">
                        <small class="text-muted">Obtén el ID desde la URL de sketchfab.com/models/<strong>ID</strong>/embed</small>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-save-fill"></i> Guardar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- MODAL EDITAR -->
<div class="modal fade" id="modalEditar" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-warning">
                <h5 class="modal-title"><i class="bi bi-pencil-fill"></i> Editar Producto</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="productos.jsp">
                <input type="hidden" name="accion" value="editar">
                <input type="hidden" name="idPro" id="eIdPro">
                <div class="modal-body row g-3">
                    <div class="col-md-8">
                        <label class="form-label fw-bold">Nombre</label>
                        <input type="text" name="nombre" id="eNombre" class="form-control" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Categoría</label>
                        <select name="idCat" id="eIdCat" class="form-select">
                            <% for (String[] c : cats) { %>
                                <option value="<%= c[0] %>"><%= c[1] %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Precio ($)</label>
                        <input type="number" name="precio" id="ePrecio" class="form-control" step="0.01" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Stock</label>
                        <input type="number" name="stock" id="eStock" class="form-control" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Descuento (%)</label>
                        <input type="number" name="descuento" id="eDescuento" class="form-control" step="0.01" min="0" max="100">
                    </div>
                    <div class="col-md-8">
                        <label class="form-label fw-bold">Sketchfab Model ID</label>
                        <input type="text" name="sketchfabId" id="eSketchfab" class="form-control">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Estado</label>
                        <select name="activo" id="eActivo" class="form-select">
                            <option value="1">✅ Activo</option>
                            <option value="0">❌ Inactivo</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-warning"><i class="bi bi-save-fill"></i> Actualizar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function abrirEditar(id, nombre, idCat, precio, stock, descuento, sketchfab, activo) {
    document.getElementById('eIdPro').value    = id;
    document.getElementById('eNombre').value   = nombre;
    document.getElementById('eIdCat').value    = idCat;
    document.getElementById('ePrecio').value   = precio;
    document.getElementById('eStock').value    = stock;
    document.getElementById('eDescuento').value= descuento;
    document.getElementById('eSketchfab').value= sketchfab;
    document.getElementById('eActivo').value   = activo;
    new bootstrap.Modal(document.getElementById('modalEditar')).show();
}
</script>
</body>
</html>
