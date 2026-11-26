package com.soundlink.datos;

import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Agrupacion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class AgrupacionDAO {
    private static final List<Agrupacion> AGRUPACIONES_FALLBACK = new ArrayList<>();

    static {
        AGRUPACIONES_FALLBACK.add(new Agrupacion(1, "Son Caribe", "Salsa", "Barranquilla", 8,
            Arrays.asList("Carlos Mendoza (Voz)", "Andrés Pineda (Piano)", "Luis Orozco (Congas)", "Sofía Díaz (Trompeta)")));
        AGRUPACIONES_FALLBACK.add(new Agrupacion(2, "Los Eternos", "Rock", "Bogotá", 4,
            Arrays.asList("Mateo Rojas (Voz/Guitarra)", "Daniela Cruz (Bajo)", "Julián Soto (Batería)", "Camila Vélez (Teclados)")));
    }

    public List<Agrupacion> listarTodas() {
        List<Agrupacion> lista = new ArrayList<>();
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM agrupacion ORDER BY id_agrupacion");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                List<String> ints = Arrays.stream(rs.getString("integrantes_lista").split(",")).map(String::trim).collect(Collectors.toList());
                lista.add(new Agrupacion(
                    rs.getInt("id_agrupacion"),
                    rs.getString("nombre"),
                    rs.getString("genero_principal"),
                    rs.getString("ciudad"),
                    rs.getInt("numero_integrantes"),
                    ints
                ));
            }
            if (!lista.isEmpty()) return lista;
        } catch (Exception ignored) {}
        return new ArrayList<>(AGRUPACIONES_FALLBACK);
    }
}
