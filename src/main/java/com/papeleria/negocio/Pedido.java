package com.papeleria.negocio;

import com.papeleria.datos.Conexion;
import java.sql.*;
import java.util.*;

public class Pedido {
    private int id, idUs;
    private double total;
    private String fecha, estado, nombreUs, correoUs;

    public Pedido() {}

    public int getId()               { return id; }
    public void setId(int v)         { id = v; }
    public int getIdUs()             { return idUs; }
    public void setIdUs(int v)       { idUs = v; }
    public double getTotal()         { return total; }
    public void setTotal(double v)   { total = v; }
    public String getFecha()         { return fecha; }
    public void setFecha(String v)   { fecha = v; }
    public String getEstado()        { return estado; }
    public void setEstado(String v)  { estado = v; }
    public String getNombreUs()      { return nombreUs; }
    public void setNombreUs(String v){ nombreUs = v; }
    public String getCorreoUs()      { return correoUs; }
    public void setCorreoUs(String v){ correoUs = v; }

    public static List<Pedido> listarPorUsuario(int idUs) {
        List<Pedido> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT p.*,u.nombre_us,u.correo_us FROM tb_pedido p " +
                "JOIN tb_usuario u ON p.id_us=u.id_us " +
                "WHERE p.id_us=? ORDER BY p.fecha_ped DESC");
            ps.setInt(1, idUs);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(fromRs(rs));
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static List<Pedido> listarTodos() {
        List<Pedido> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT p.*,u.nombre_us,u.correo_us FROM tb_pedido p " +
                "JOIN tb_usuario u ON p.id_us=u.id_us ORDER BY p.fecha_ped DESC");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(fromRs(rs));
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static List<Map<String,String>> detalle(int idPed) {
        List<Map<String,String>> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT pr.nombre_pro,d.cantidad,d.precio_unit,d.descuento," +
                "(d.cantidad * d.precio_unit * (1 - d.descuento/100)) AS subtotal " +
                "FROM tb_detalle_pedido d " +
                "JOIN tb_producto pr ON d.id_pro=pr.id_pro WHERE d.id_ped=?");
            ps.setInt(1, idPed);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String,String> row = new LinkedHashMap<>();
                row.put("nombre",    rs.getString("nombre_pro"));
                row.put("cantidad",  String.valueOf(rs.getInt("cantidad")));
                row.put("precio",    String.format("%.2f", rs.getDouble("precio_unit")));
                row.put("descuento", String.format("%.0f%%", rs.getDouble("descuento")));
                row.put("subtotal",  String.format("%.2f", rs.getDouble("subtotal")));
                lista.add(row);
            }
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    private static Pedido fromRs(ResultSet rs) throws SQLException {
        Pedido p = new Pedido();
        p.setId(rs.getInt("id_ped"));
        p.setIdUs(rs.getInt("id_us"));
        p.setTotal(rs.getDouble("total_ped"));
        p.setFecha(rs.getString("fecha_ped"));
        p.setEstado(rs.getString("estado_ped"));
        p.setNombreUs(rs.getString("nombre_us"));
        p.setCorreoUs(rs.getString("correo_us"));
        return p;
    }
}