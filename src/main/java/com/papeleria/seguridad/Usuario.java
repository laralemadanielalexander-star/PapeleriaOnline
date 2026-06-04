package com.papeleria.seguridad;

import com.papeleria.datos.Conexion;
import java.sql.*;
import java.util.*;

public class Usuario {
    private int id, perfil, estadoCivil;
    private String nombre, cedula, correo, clave;
    private boolean activo;

    public Usuario() {}

    public int getId()               { return id; }
    public void setId(int v)         { id = v; }
    public int getPerfil()           { return perfil; }
    public void setPerfil(int v)     { perfil = v; }
    public int getEstadoCivil()      { return estadoCivil; }
    public void setEstadoCivil(int v){ estadoCivil = v; }
    public String getNombre()        { return nombre; }
    public void setNombre(String v)  { nombre = v; }
    public String getCedula()        { return cedula; }
    public void setCedula(String v)  { cedula = v; }
    public String getCorreo()        { return correo; }
    public void setCorreo(String v)  { correo = v; }
    public String getClave()         { return clave; }
    public void setClave(String v)   { clave = v; }
    public boolean isActivo()        { return activo; }
    public void setActivo(boolean v) { activo = v; }

    public String verificarLogin() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT id_us,nombre_us,id_per FROM tb_usuario " +
                "WHERE correo_us=? AND clave_us=? AND activo_us=true");
            ps.setString(1, correo);
            ps.setString(2, clave);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                setId(rs.getInt("id_us"));
                setNombre(rs.getString("nombre_us"));
                setPerfil(rs.getInt("id_per"));
                rs.close(); ps.close(); con.getConexion().close();
                return "ok";
            }
            rs.close(); ps.close(); con.getConexion().close();
            return "credenciales incorrectas";
        } catch (Exception e) { return e.getMessage(); }
    }

    public String ingresarCliente() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "INSERT INTO tb_usuario(id_per,id_est,nombre_us,cedula_us,correo_us,clave_us) " +
                "VALUES(?,?,?,?,?,?)");
            ps.setInt(1, 2);
            ps.setInt(2, estadoCivil);
            ps.setString(3, nombre);
            ps.setString(4, cedula);
            ps.setString(5, correo);
            ps.setString(6, clave);
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "Insercion correcta";
        } catch (Exception e) { return e.getMessage(); }
    }

    public String actualizarAdmin() {
        Conexion con = new Conexion();
        try {
            String sql = (clave != null && !clave.isBlank())
                ? "UPDATE tb_usuario SET nombre_us=?,correo_us=?,id_per=?,activo_us=?,clave_us=? WHERE id_us=?"
                : "UPDATE tb_usuario SET nombre_us=?,correo_us=?,id_per=?,activo_us=? WHERE id_us=?";
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, correo);
            ps.setInt(3, perfil);
            ps.setBoolean(4, activo);
            if (clave != null && !clave.isBlank()) {
                ps.setString(5, clave);
                ps.setInt(6, id);
            } else {
                ps.setInt(5, id);
            }
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public String crearVendedor() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "INSERT INTO tb_usuario(id_per,id_est,nombre_us,cedula_us,correo_us,clave_us) " +
                "VALUES(3,1,?,?,?,?)");
            ps.setString(1, nombre);
            ps.setString(2, cedula != null ? cedula : "0000000000");
            ps.setString(3, correo);
            ps.setString(4, clave);
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public static List<Map<String,String>> listarTodos() {
        List<Map<String,String>> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT u.id_us,u.nombre_us,u.cedula_us,u.correo_us,u.activo_us," +
                "per.descripcion_per,est.descripcion_est " +
                "FROM tb_usuario u " +
                "JOIN tb_perfil per ON u.id_per=per.id_per " +
                "JOIN tb_estadocivil est ON u.id_est=est.id_est " +
                "ORDER BY u.id_us");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String,String> row = new LinkedHashMap<>();
                row.put("id",     rs.getString("id_us"));
                row.put("nombre", rs.getString("nombre_us"));
                row.put("cedula", rs.getString("cedula_us"));
                row.put("correo", rs.getString("correo_us"));
                row.put("perfil", rs.getString("descripcion_per"));
                row.put("estado", rs.getString("descripcion_est"));
                row.put("activo", rs.getBoolean("activo_us") ? "Sí" : "No");
                lista.add(row);
            }
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static Map<String,String> buscarPorId(int idUs) {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT u.*,per.descripcion_per FROM tb_usuario u " +
                "JOIN tb_perfil per ON u.id_per=per.id_per WHERE u.id_us=?");
            ps.setInt(1, idUs);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Map<String,String> row = new LinkedHashMap<>();
                row.put("id",     rs.getString("id_us"));
                row.put("nombre", rs.getString("nombre_us"));
                row.put("cedula", rs.getString("cedula_us"));
                row.put("correo", rs.getString("correo_us"));
                row.put("perfil", rs.getString("id_per"));
                row.put("activo", rs.getBoolean("activo_us") ? "true" : "false");
                rs.close(); ps.close(); con.getConexion().close();
                return row;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}