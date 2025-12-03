package com.skillnest.web.DAO;

import java.sql.*;

import com.skillnest.web.models.Usuario;

public class UsuarioDAO {
    public Usuario obtenerUsuarioPorId(int id) {
        Usuario usuario = null;
        try (Connection conn = Conexion.getConnection()) {
            String sql = "SELECT * FROM usuarios WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                usuario = new Usuario();
                usuario.setNombre(rs.getString("nombre"));
                usuario.setPassword(rs.getString("correo"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }
}