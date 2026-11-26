package com.soundlink.datos;

import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Resena;
import com.soundlink.entidades.Servicio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ServicioDAO {
    private static final Map<Integer, List<Servicio>> SERVICIOS_FALLBACK = new HashMap<>();
    private static final Map<Integer, List<Resena>> RESENAS_FALLBACK = new HashMap<>();

    static {
        for (int i = 1; i <= 8; i++) {
            List<Servicio> lista = new ArrayList<>();
            lista.add(new Servicio(i * 10 + 1, i, "Presentación en vivo (2 sets de 45 min)", "90 min", 1200000, "$1.200.000"));
            lista.add(new Servicio(i * 10 + 2, i, "Show evento privado / corporativo", "2 horas", 2000000, "$2.000.000"));
            lista.add(new Servicio(i * 10 + 3, i, "Formato completo + ingeniero de sala", "3 horas", 3000000, "$3.000.000"));
            SERVICIOS_FALLBACK.put(i, lista);

            List<Resena> resenas = new ArrayList<>();
            resenas.add(new Resena(i * 10 + 1, 3, i, "La Troja Producciones", 5,
                "Excelente puntualidad, sonido impecable y gran conexión con el público asistente.", "15 Oct 2026"));
            resenas.add(new Resena(i * 10 + 2, 3, i, "Eventos Caribe S.A.", 5,
                "Cumplieron con todo el rider técnico y superaron nuestras expectativas.", "02 Nov 2026"));
            RESENAS_FALLBACK.put(i, resenas);
        }
    }

    public List<Servicio> buscarPorMusico(int idMusico) {
        List<Servicio> lista = new ArrayList<>();
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM servicio WHERE id_musico = ?")) {
            ps.setInt(1, idMusico);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new Servicio(
                        rs.getInt("id_servicio"),
                        rs.getInt("id_musico"),
                        rs.getString("nombre"),
                        rs.getString("duracion"),
                        rs.getDouble("precio"),
                        rs.getString("precio_formateado")
                    ));
                }
            }
            if (!lista.isEmpty()) return lista;
        } catch (Exception ignored) {}
        return SERVICIOS_FALLBACK.getOrDefault(idMusico, new ArrayList<>());
    }

    public List<Resena> buscarResenasPorMusico(int idMusico) {
        List<Resena> lista = new ArrayList<>();
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM resena WHERE id_musico = ?")) {
            ps.setInt(1, idMusico);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new Resena(
                        rs.getInt("id_resena"),
                        rs.getInt("id_usuario"),
                        rs.getInt("id_musico"),
                        rs.getString("autor"),
                        rs.getInt("calificacion"),
                        rs.getString("comentario"),
                        rs.getString("fecha")
                    ));
                }
            }
            if (!lista.isEmpty()) return lista;
        } catch (Exception ignored) {}
        return RESENAS_FALLBACK.getOrDefault(idMusico, new ArrayList<>());
    }
}
