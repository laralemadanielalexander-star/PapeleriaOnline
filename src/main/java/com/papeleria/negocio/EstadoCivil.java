package com.papeleria.negocio;

import com.papeleria.datos.Conexion;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Clase EstadoCivil - Capa de Negocios
 * Consulta los estados civiles desde tb_estadocivil
 */
public class EstadoCivil {

    private int id;
    private String descripcion;

    public EstadoCivil() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    /**
     * Retorna la descripción del estado civil dado su ID
     */
    public String mostrarEstadoCivil() {
        String result = "";
        Conexion con = new Conexion();
        PreparedStatement pr = null;
        ResultSet rs = null;
        try {
            pr = con.getConexion().prepareStatement("SELECT descripcion_est FROM tb_estadocivil WHERE id_est = ?");
            pr.setInt(1, this.getId());
            rs = pr.executeQuery();
            if (rs.next()) {
                result = rs.getString("descripcion_est");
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
