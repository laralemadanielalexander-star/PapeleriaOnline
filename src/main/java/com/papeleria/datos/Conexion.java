package com.papeleria.datos;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    private Connection conexion;
    private final String URL     = "jdbc:postgresql://localhost:5432/papeleria_db";
    private final String USUARIO = "postgres";
    private final String CLAVE   = "admin";

    public Conexion() {
        try {
            Class.forName("org.postgresql.Driver");
            conexion = DriverManager.getConnection(URL, USUARIO, CLAVE);
        } catch (Exception ex) {
            System.out.println("Error de conexión: " + ex.getMessage());
        }
    }

    public Connection getConexion() {
        return conexion;
    }
}