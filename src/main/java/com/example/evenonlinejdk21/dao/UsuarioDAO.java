package com.example.evenonlinejdk21.dao;

import com.example.evenonlinejdk21.modelo.Usuario;
import com.example.evenonlinejdk21.database.ConexionOracle;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {

    public Usuario validarLogin(String correo, String contrasena) {
        Usuario usuario = null;

        String sql = "SELECT ID_USUARIO, ID_ROL, NOMBRE, APELLIDOS, CORREO, TELEFONO, ESTADO " +
                "FROM USUARIOS " +
                "WHERE LOWER(TRIM(CORREO)) = LOWER(TRIM(?)) " +
                "AND TRIM(CONTRASENA_HASH) = TRIM(?) " +
                "AND UPPER(TRIM(ESTADO)) = 'A'";

        try (Connection con = ConexionOracle.getInstancia().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, correo);
            ps.setString(2, contrasena);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    usuario = new Usuario();
                    usuario.setIdUsuario(rs.getInt("ID_USUARIO"));
                    usuario.setIdRol(rs.getInt("ID_ROL"));
                    usuario.setNombre(rs.getString("NOMBRE"));
                    usuario.setApellidos(rs.getString("APELLIDOS"));
                    usuario.setCorreo(rs.getString("CORREO"));
                    usuario.setTelefono(rs.getString("TELEFONO"));
                    usuario.setEstado(rs.getString("ESTADO"));
                }
            }
        } catch (SQLException e) {
            System.err.println("[ERROR SQL] Error en validarLogin: " + e.getMessage());
        }

        return usuario;
    }
}