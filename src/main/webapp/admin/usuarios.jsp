<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.seguridad.Usuario, java.util.*" %>
<%
    String usrNombre = (String) session.getAttribute("usuarioNombre");
    Integer usrPerfil = (Integer) session.getAttribute("usuarioPerfil");
    if (usrNombre == null || usrPerfil == null || usrPerfil != 1) {
        response.sendRedirect("../login.jsp"); return;
    }

    String accion = request.getParameter("accion");
    String msg = "", msgTipo = "success";

    if ("editar".equals(accion)) {
        Usuario u = new Usuario();
        u.setId(Integer.parseInt(request.getParameter("idUs")));
        u.setNombre(request.getParameter("nombre"));
        u.setCorreo(request.getParameter("correo"));
        u.setPerfil(Integer.parseInt(request.getParameter("perfil")));
        u.setActivo("1".equals(request.getParameter("activo")));
        String nuevaClave = request.getParameter("clave");
        u.setClave((nuevaClave != null && !nuevaClave.isBlank()) ? nuevaClave : null);
        String r = u.actualizarAdmin();
        msg = "ok".equals(r) ? "✅ Usuario actualizado." : "❌ Error: " + r;
        if (!"ok".equals(r)) msgTipo = "danger";
    }

    List<Map<String,String>> usuarios = Usuario.listarTodos();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Usuarios | Admin</title>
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
    <a href="usuarios.jsp" class="active"><i class="bi bi-people-fill me-2"></i>Usuarios</a>
    <a href="vendedores.jsp"><i class="bi bi-person-badge-fill me-2"></i>Vendedores</a>
    <a href="pedidos.jsp"><i class="bi bi-receipt-cutoff me-2"></i>Pedidos</a>
    <div class="section-label">Acciones</div>
    <a href="../index.jsp"><i class="bi bi-house-fill me-2"></i>Ver Tienda</a>
    <a href="../logout.jsp" class="text-danger"><i class="bi bi-box-arrow-right me-2"></i>Cerrar Sesión</a>
</div>

<div class="main-content">
    <div class="topbar">
        <div><h5 class="mb-0 fw-bold"><i class="bi bi-people-fill"></i> Gestión de Usuarios</h5><small class="text-muted">Ver, editar y gestionar cuentas</small></div>
        <span class="badge bg-danger">ADMIN: <%= usrNombre %></span>
    </div>

    <% if (!msg.isEmpty()) { %>
        <div class="alert alert-<%= msgTipo %> alert-dismissible fade show">
            <%= msg %> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- FILTRO POR PERFIL -->
    <div class="mb-3">
        <button class="btn btn-sm btn-outline-secondary me-1" onclick="filtrar('todos')">Todos (<%= usuarios.size() %>)</button>
        <button class="btn btn-sm btn-outline-primary me-1" onclick="filtrar('CLIENTE')">👤 Clientes</button>
        <button class="btn btn-sm btn-outline-success me-1" onclick="filtrar('VENDEDOR')">🏷️ Vendedores</button>
        <button class="btn btn-sm btn-outline-danger me-1" onclick="filtrar('ADMINISTRADOR')">🔑 Admins</button>
    </div>

    <div class="card shadow-sm" style="border-radius:12px; overflow:hidden;">
        <div class="table-responsive">
            <table class="table table-hover mb-0 align-middle" id="tablaUsuarios">
                <thead class="table-dark">
                    <tr>
                        <th>#</th><th>Nombre</th><th>Cédula</th><th>Correo</th>
                        <th>Perfil</th><th>Est. Civil</th><th>Activo</th><th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Map<String,String> u : usuarios) { %>
                    <tr data-perfil="<%= u.get("perfil") %>">
                        <td><%= u.get("id") %></td>
                        <td><strong><%= u.get("nombre") %></strong></td>
                        <td><small><%= u.get("cedula") %></small></td>
                        <td><small><%= u.get("correo") %></small></td>
                        <td>
                            <% String perf = u.get("perfil"); %>
                            <span class="badge <%= "ADMINISTRADOR".equals(perf) ? "bg-danger" : "VENDEDOR".equals(perf) ? "bg-success" : "bg-primary" %>">
                                <%= perf %>
                            </span>
                        </td>
                        <td><small><%= u.get("estado") %></small></td>
                        <td>
                            <span class="badge <%= "Sí".equals(u.get("activo")) ? "bg-success" : "bg-secondary" %>">
                                <%= "Sí".equals(u.get("activo")) ? "Activo" : "Inactivo" %>
                            </span>
                        </td>
                        <td>
                            <button class="btn btn-warning btn-sm"
                                onclick="abrirEditar('<%= u.get("id") %>','<%= u.get("nombre").replace("'","\\'") %>','<%= u.get("correo") %>','<%= u.get("perfil").equals("ADMINISTRADOR")?"1":u.get("perfil").equals("VENDEDOR")?"3":"2" %>','<%= "Sí".equals(u.get("activo"))?"1":"0" %>')">
                                <i class="bi bi-pencil-fill"></i> Editar
                            </button>
                            <a href="pedidos.jsp?idUs=<%= u.get("id") %>" class="btn btn-info btn-sm text-white">
                                <i class="bi bi-receipt"></i> Pedidos
                            </a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- MODAL EDITAR USUARIO -->
<div class="modal fade" id="modalEditar" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-warning">
                <h5 class="modal-title"><i class="bi bi-pencil-fill"></i> Editar Usuario</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="usuarios.jsp">
                <input type="hidden" name="accion" value="editar">
                <input type="hidden" name="idUs" id="eId">
                <div class="modal-body row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Nombre</label>
                        <input type="text" name="nombre" id="eNombre" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Correo</label>
                        <input type="email" name="correo" id="eCorreo" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Perfil</label>
                        <select name="perfil" id="ePerfil" class="form-select">
                            <option value="2">👤 CLIENTE</option>
                            <option value="3">🏷️ VENDEDOR</option>
                            <option value="1">🔑 ADMINISTRADOR</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Estado</label>
                        <select name="activo" id="eActivo" class="form-select">
                            <option value="1">✅ Activo</option>
                            <option value="0">❌ Inactivo</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <label class="form-label fw-bold">Nueva Contraseña <small class="text-muted">(dejar vacío para no cambiar)</small></label>
                        <input type="password" name="clave" class="form-control" placeholder="Nueva clave (opcional)">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-warning"><i class="bi bi-save-fill"></i> Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function abrirEditar(id, nombre, correo, perfil, activo) {
    document.getElementById('eId').value     = id;
    document.getElementById('eNombre').value = nombre;
    document.getElementById('eCorreo').value = correo;
    document.getElementById('ePerfil').value = perfil;
    document.getElementById('eActivo').value = activo;
    new bootstrap.Modal(document.getElementById('modalEditar')).show();
}
function filtrar(tipo) {
    document.querySelectorAll('#tablaUsuarios tbody tr').forEach(tr => {
        tr.style.display = (tipo === 'todos' || tr.dataset.perfil === tipo) ? '' : 'none';
    });
}
</script>
</body>
</html>
