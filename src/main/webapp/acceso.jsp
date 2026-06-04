<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.papeleria.seguridad.Usuario" %>
<%
    String correo = request.getParameter("txtEmail");
    String clave  = request.getParameter("txtClave");

    if (correo == null || correo.isEmpty() || clave == null || clave.isEmpty()) {
        request.setAttribute("error", "Por favor ingresa tu correo y contraseña.");
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    Usuario u = new Usuario();
    u.setCorreo(correo);
    u.setClave(clave);
    String resultado = u.verificarLogin();

    if ("ok".equals(resultado)) {
        session.setAttribute("usuarioNombre", u.getNombre());
        session.setAttribute("usuarioId",     u.getId());
        session.setAttribute("usuarioPerfil", u.getPerfil());

        // Redirigir según perfil
        int perfil = u.getPerfil();
        if (perfil == 1) {
            response.sendRedirect("admin/index.jsp");       // Administrador
        } else if (perfil == 3) {
            response.sendRedirect("vendedor/index.jsp");    // Vendedor
        } else {
            response.sendRedirect("productos.jsp");         // Cliente → va directo a productos 3D
        }
    } else {
        request.setAttribute("error", "Credenciales incorrectas. Verifica tu correo y contraseña.");
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
%>
