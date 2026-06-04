package com.papeleria.negocio;

import com.papeleria.datos.Conexion;
import java.sql.*;
import java.util.*;

public class Carrito {
    private int id, idUs, idPro, cantidad;
    private String nombrePro, sketchfabId;
    private double precio, descuento;

    public Carrito() {}

    public int getId()             { return id; }
    public void setId(int v)       { id = v; }
    public int getIdUs()           { return idUs; }
    public void setIdUs(int v)     { idUs = v; }
    public int getIdPro()          { return idPro; }
    public void setIdPro(int v)    { idPro = v; }
    public int getCantidad()       { return cantidad; }
    public void setCantidad(int v) { cantidad = v; }
    public String getNombrePro()   { return nombrePro; }
    public void setNombrePro(String v){ nombrePro = v; }
    public String getSketchfabId() { return sketchfabId; }
    public void setSketchfabId(String v){ sketchfabId = v; }
    public double getPrecio()      { return precio; }
    public void setPrecio(double v){ precio = v; }
    public double getDescuento()      { return descuento; }
    public void setDescuento(double v){ descuento = v; }
    public double getPrecioFinal() { return precio * (1 - descuento / 100.0); }
    public double getSubtotal()    { return getPrecioFinal() * cantidad; }

    public static String agregar(int idUs, int idPro, int cantidad) {
        Conexion con = new Conexion();
        try {
            PreparedStatement check = con.getConexion().prepareStatement(
                "SELECT id_car,cantidad FROM tb_carrito WHERE id_us=? AND id_pro=?");
            check.setInt(1, idUs); check.setInt(2, idPro);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                int idCar = rs.getInt("id_car");
                int cant  = rs.getInt("cantidad") + cantidad;
                rs.close(); check.close();
                PreparedStatement upd = con.getConexion().prepareStatement(
                    "UPDATE tb_carrito SET cantidad=? WHERE id_car=?");
                upd.setInt(1, cant); upd.setInt(2, idCar);
                upd.executeUpdate(); upd.close();
            } else {
                rs.close(); check.close();
                PreparedStatement ins = con.getConexion().prepareStatement(
                    "INSERT INTO tb_carrito(id_us,id_pro,cantidad) VALUES(?,?,?)");
                ins.setInt(1, idUs); ins.setInt(2, idPro); ins.setInt(3, cantidad);
                ins.executeUpdate(); ins.close();
            }
            con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public static String eliminar(int idCar) {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "DELETE FROM tb_carrito WHERE id_car=?");
            ps.setInt(1, idCar); ps.executeUpdate();
            ps.close(); con.getConexion().close();
            return "ok";
        } catch (Exception e) { return e.getMessage(); }
    }

    public static List<Carrito> listarPorUsuario(int idUs) {
        List<Carrito> lista = new ArrayList<>();
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "SELECT c.id_car,c.id_us,c.id_pro,c.cantidad," +
                "p.nombre_pro,p.precio_pro,p.descuento_pro,p.sketchfab_id " +
                "FROM tb_carrito c JOIN tb_producto p ON c.id_pro=p.id_pro " +
                "WHERE c.id_us=? ORDER BY c.id_car");
            ps.setInt(1, idUs);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Carrito c = new Carrito();
                c.setId(rs.getInt("id_car"));
                c.setIdUs(rs.getInt("id_us"));
                c.setIdPro(rs.getInt("id_pro"));
                c.setCantidad(rs.getInt("cantidad"));
                c.setNombrePro(rs.getString("nombre_pro"));
                c.setPrecio(rs.getDouble("precio_pro"));
                c.setDescuento(rs.getDouble("descuento_pro"));
                c.setSketchfabId(rs.getString("sketchfab_id"));
                lista.add(c);
            }
            rs.close(); ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public static void vaciar(int idUs) {
        Conexion con = new Conexion();
        try {
            PreparedStatement ps = con.getConexion().prepareStatement(
                "DELETE FROM tb_carrito WHERE id_us=?");
            ps.setInt(1, idUs); ps.executeUpdate();
            ps.close(); con.getConexion().close();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public static String confirmarPedido(int idUs) {
        Conexion con = new Conexion();
        try {
            List<Carrito> items = listarPorUsuario(idUs);
            if (items.isEmpty()) return "Carrito vacío";
            double total = 0;
            for (Carrito c : items) total += c.getSubtotal();

            PreparedStatement ped = con.getConexion().prepareStatement(
                "INSERT INTO tb_pedido(id_us,total_ped) VALUES(?,?) RETURNING id_ped");
            ped.setInt(1, idUs); ped.setDouble(2, total);
            ResultSet rsPed = ped.executeQuery();
            rsPed.next();
            int idPed = rsPed.getInt("id_ped");
            rsPed.close(); ped.close();

            for (Carrito c : items) {
                PreparedStatement det = con.getConexion().prepareStatement(
                    "INSERT INTO tb_detalle_pedido(id_ped,id_pro,cantidad,precio_unit,descuento) " +
                    "VALUES(?,?,?,?,?)");
                det.setInt(1, idPed); det.setInt(2, c.getIdPro());
                det.setInt(3, c.getCantidad()); det.setDouble(4, c.getPrecio());
                det.setDouble(5, c.getDescuento());
                det.executeUpdate(); det.close();

                PreparedStatement stk = con.getConexion().prepareStatement(
                    "UPDATE tb_producto SET stock_pro=stock_pro-? WHERE id_pro=?");
                stk.setInt(1, c.getCantidad()); stk.setInt(2, c.getIdPro());
                stk.executeUpdate(); stk.close();
            }
            vaciar(idUs);
            con.getConexion().close();
            return "ok:" + idPed;
        } catch (Exception e) { return e.getMessage(); }
    }
}