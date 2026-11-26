package com.soundlink.datos;

import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Solicitud;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class SolicitudDAO {

    public Solicitud guardar(Solicitud s) {
        String sql = "INSERT INTO solicitud (id_usuario, id_musico, nombre_destino, fecha_evento, precio_ofertado, mensaje, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?) RETURNING id_solicitud";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (s.getIdUsuario() > 0) ps.setInt(1, s.getIdUsuario());
            else ps.setNull(1, java.sql.Types.INTEGER);

            if (s.getIdMusico() > 0) ps.setInt(2, s.getIdMusico());
            else ps.setNull(2, java.sql.Types.INTEGER);

            ps.setString(3, s.getNombreDestino());
            ps.setDate(4, Date.valueOf(s.getFechaEvento()));
            ps.setDouble(5, s.getPrecioOfertado());
            ps.setString(6, s.getMensaje());
            ps.setString(7, s.getEstado() != null ? s.getEstado() : "Pendiente");

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    s.setIdSolicitud(rs.getInt("id_solicitud"));
                }
            }
            System.out.println("[PostgreSQL] Solicitud guardada en BD: ID=" + s.getIdSolicitud() + " -> " + s.getNombreDestino());
            return s;
        } catch (Exception e) {
            System.err.println("[SoundLink] Fallback memoria al guardar solicitud: " + e.getMessage());
            return s;
        }
    }

    public List<Solicitud> listarPorUsuario(int idUsuario) {
        List<Solicitud> lista = new ArrayList<>();
        String sql = "SELECT id_solicitud, id_usuario, id_musico, nombre_destino, fecha_evento, precio_ofertado, mensaje, estado " +
                     "FROM solicitud WHERE id_usuario = ? ORDER BY id_solicitud DESC";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new Solicitud(
                        rs.getInt("id_solicitud"),
                        rs.getInt("id_usuario"),
                        rs.getInt("id_musico"),
                        rs.getString("nombre_destino"),
                        rs.getString("fecha_evento"),
                        rs.getDouble("precio_ofertado"),
                        rs.getString("mensaje"),
                        rs.getString("estado")
                    ));
                }
            }
        } catch (Exception ignored) {}
        return lista;
    }
}
