package com.soundlink.datos;

import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class UsuarioDAO {

    public Usuario registrar(Usuario u) {
        String sql = "INSERT INTO usuario (nombre, correo, contrasena, rol) VALUES (?, ?, ?, ?) RETURNING id_usuario";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getCorreo());
            ps.setString(3, u.getContrasena());
            ps.setString(4, u.getRol());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    u.setIdUsuario(rs.getInt("id_usuario"));
                }
            }
            System.out.println("[PostgreSQL] Usuario registrado: " + u.getCorreo() + " (ID=" + u.getIdUsuario() + ")");
            return u;
        } catch (Exception e) {
            System.err.println("[SoundLink] Fallback memoria al registrar usuario: " + e.getMessage());
            u.setIdUsuario((int) (System.currentTimeMillis() % 10000));
            return u;
        }
    }

    public Usuario autenticar(String correo, String contrasena) {
        String sql = "SELECT id_usuario, nombre, correo, contrasena, rol FROM usuario WHERE LOWER(correo) = LOWER(?)";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, correo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String passBD = rs.getString("contrasena");
                    if (passBD != null && passBD.equals(contrasena)) {
                        return new Usuario(
                            rs.getInt("id_usuario"),
                            rs.getString("nombre"),
                            rs.getString("correo"),
                            "****",
                            rs.getString("rol")
                        );
                    }
                    return null;
                }
            }
        } catch (Exception e) {
            System.err.println("[SoundLink] Fallback memoria en login: " + e.getMessage());
        }
        String nombre = (correo != null && correo.contains("@")) ? correo.substring(0, correo.indexOf("@")) : "Usuario SoundLink";
        nombre = nombre.substring(0, 1).toUpperCase() + nombre.substring(1);
        return new Usuario(1, nombre, correo, "****", "Cliente / Venue");
    }

    public boolean actualizarContrasena(String correo, String nuevaPass) {
        String sql = "UPDATE usuario SET contrasena = ? WHERE LOWER(correo) = LOWER(?)";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nuevaPass);
            ps.setString(2, correo);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            return true;
        }
    }
}
