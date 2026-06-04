package com.papeleria.negocio;

import com.papeleria.datos.Conexion;
import java.sql.*;
import java.util.*;

public class Producto {
    private int id, idCat, stock;
    private String nombre, sketchfabId;
    private double precio, descuento;
    private boolean activo;

    // Mapa estático de id_pro -> archivo .glb local
    private static final Map<Integer, String> GLB_MAP = new LinkedHashMap<>();
    static {
        GLB_MAP.put(1,  "lapiz.glb");
        GLB_MAP.put(2,  "cuaderno.glb");
        GLB_MAP.put(3,  "esfero.glb");
        GLB_MAP.put(4,  "tijera.glb");
        GLB_MAP.put(5,  "regla.glb");
        GLB_MAP.put(6,  "mochila.glb");
        GLB_MAP.put(7,  "crayones.glb");
        GLB_MAP.put(8,  "papel.glb");
        GLB_MAP.put(9,  "colores.glb");
        GLB_MAP.put(10, "grapadora.glb");
        GLB_MAP.put(11, "agenda.glb");
        GLB_MAP.put(12, "borrador.glb");
    }

    public Producto() {}

    public int getId()                  { return id; }
    public void setId(int v)            { id = v; }
    public int getIdCat()               { return idCat; }
    public void setIdCat(int v)         { idCat = v; }
    public int getStock()               { return stock; }
    public void setStock(int v)         { stock = v; }
    public String getNombre()           { return nombre; }
    public void setNombre(String v)     { nombre = v; }
    public String getSketchfabId()      { return sketchfabId; }
    public void setSketchfabId(String v){ sketchfabId = v; }
    public double getPrecio()           { return precio; }
    public void setPrecio(double v)     { precio = v; }
    public double getDescuento()        { return descuento; }
    public void setDescuento(double v)  { descuento = v; }
    public boolean isActivo()           { return activo; }
    public void setActivo(boolean v)    { activo = v; }
    public double getPrecioFinal()      { return precio * (1 - descuento / 100.0); }

    // Retorna el nombre del archivo .glb local para este producto
    public String getGlbFile() {
        return GLB_MAP.getOrDefault(this.id, "");
    }

    // Retorna la ruta completa relativa para usar en el JSP
    public String getGlbPath() {
        String f = getGlbFile();
        return f.isEmpty() ? "" : "imagenes-3d/" + f;
    }

    public static List<Producto> listarActivos() {
        List<Producto> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT p.*,c.nombre_cat FROM tb_producto p " +
                "JOIN tb_categoria c ON p.id_cat=c.id_cat " +
                "WHERE p.activo_pro=true ORDER BY p.id_pro");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(fromRs(rs));
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static List<Producto> listarTodos() {
        List<Producto> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT p.*,c.nombre_cat FROM tb_producto p " +
                "JOIN tb_categoria c ON p.id_cat=c.id_cat ORDER BY p.id_pro");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(fromRs(rs));
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static Producto buscarPorId(int idPro) {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT p.*,c.nombre_cat FROM tb_producto p " +
                "JOIN tb_categoria c ON p.id_cat=c.id_cat WHERE p.id_pro=?");
            ps.setInt(1, idPro);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return fromRs(rs);
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public String insertar() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "INSERT INTO tb_producto(id_cat,nombre_pro,precio_pro,stock_pro," +
                "descuento_pro,sketchfab_id) VALUES(?,?,?,?,?,?)");
            ps.setInt(1, idCat);
            ps.setString(2, nombre);
            ps.setDouble(3, precio);
            ps.setInt(4, stock);
            ps.setDouble(5, descuento);
            ps.setString(6, sketchfabId != null ? sketchfabId : "");
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public String actualizar() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "UPDATE tb_producto SET id_cat=?,nombre_pro=?,precio_pro=?," +
                "stock_pro=?,descuento_pro=?,sketchfab_id=?,activo_pro=? WHERE id_pro=?");
            ps.setInt(1, idCat);
            ps.setString(2, nombre);
            ps.setDouble(3, precio);
            ps.setInt(4, stock);
            ps.setDouble(5, descuento);
            ps.setString(6, sketchfabId != null ? sketchfabId : "");
            ps.setBoolean(7, activo);
            ps.setInt(8, id);
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public String actualizarVendedor() {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "UPDATE tb_producto SET descuento_pro=?,activo_pro=? WHERE id_pro=?");
            ps.setDouble(1, descuento);
            ps.setBoolean(2, activo);
            ps.setInt(3, id);
            ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    private static Producto fromRs(ResultSet rs) throws SQLException {
        Producto p = new Producto();
        p.setId(rs.getInt("id_pro"));
        p.setIdCat(rs.getInt("id_cat"));
        p.setNombre(rs.getString("nombre_pro"));
        p.setPrecio(rs.getDouble("precio_pro"));
        p.setStock(rs.getInt("stock_pro"));
        p.setDescuento(rs.getDouble("descuento_pro"));
        p.setSketchfabId(rs.getString("sketchfab_id"));
        p.setActivo(rs.getBoolean("activo_pro"));
        return p;
    }
}