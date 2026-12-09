package br.com.ifpi.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexaoDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/gestao_escolar_web?useSSL=false&serverTimezone=America/Fortaleza&allowPublicKeyRetrieval=true";
    private static final String USUARIO = "root";
    private static final String SENHA = "Abner.cg15";

    public static Connection conexaoBD() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USUARIO, SENHA);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver do MySQL não encontrado.", e);
        }
    }
}
