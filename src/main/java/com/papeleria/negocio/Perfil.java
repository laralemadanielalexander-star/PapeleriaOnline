package com.papeleria.negocio;

import com.papeleria.datos.Conexion;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Clase Perfil - Capa de Negocios
 * Gestiona los perfiles: ADMINISTRADOR, CLIENTE, VENDEDOR
 */
public class Perfil {

    private int id;
    private String descripcion;

    public Perfil() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    /**
     * Consulta el perfil dado su ID
     */
    public String consultarPerfil() {
        String result = "";
        Conexion con = new Conexion();
        PreparedStatement pr = null;
        ResultSet rs = null;
        try {
            pr = con.getConexion().prepareStatement("SELECT descripcion_per FROM tb_perfil WHERE id_per = ?");
            pr.setInt(1, this.getId());
            rs = pr.executeQuery();
            if (rs.next()) {
                result = rs.getString("descripcion_per");
            }
        } catch (Exception ex) {
            result = ex.getMessage();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pr != null) pr.close();
                con.getConexion().close();
            } catch (Exception ex) {
                System.out.print(ex.getMessage());
            }
        }
        return result;
    }
}
