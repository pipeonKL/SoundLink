package com.soundlink.datos;

import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Musico;
import com.soundlink.entidades.Venue;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class MusicoDAO {
    private static final List<Musico> MUSICOS_FALLBACK = new ArrayList<>();
    private static final List<Venue> VENUES_FALLBACK = new ArrayList<>();

    static {
        MUSICOS_FALLBACK.add(new Musico(1, 2, "Son Caribe", "Banda completa", "Salsa",
            Arrays.asList("Salsa", "Cumbia", "Folclor"), "Barranquilla", 4.9, 142,
            "estandar", "$1.200.000", 1200000, true, "Bar / Club", "Garantia Fija",
            "Orquesta caribeña con más de 12 años llevando salsa brava y fusión tropical a los mejores escenarios del país.",
            "https://images.unsplash.com/photo-1511192336575-5a79af67a629?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(2, 2, "Los Eternos", "Banda completa", "Rock",
            Arrays.asList("Rock", "Indie Rock", "Rock Alternativo"), "Bogotá", 4.9, 120,
            "estandar", "$1.500.000", 1500000, true, "Festival", "Porcentaje de Taquilla",
            "Banda bogotana de rock alternativo con sonido potente, repertorio propio y clásicos en español e inglés.",
            "https://images.unsplash.com/photo-1498038432885-c6f3f1b912ee?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(3, 2, "María Gómez", "Solista", "Vallenato",
            Arrays.asList("Vallenato", "Acústico", "Pop"), "Medellín", 4.8, 98,
            "estandar", "$900.000", 900000, true, "Evento Privado", "Garantia Fija",
            "Cantautora e intérprete de vallenato clásico y romántico con formato acústico o parranda completa.",
            "https://images.unsplash.com/photo-1516280440614-37939bbacd81?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(4, 2, "Juan Torres", "Solista", "Pop",
            Arrays.asList("Pop", "Rock", "Acústico"), "Bogotá", 4.9, 115,
            "budget", "$750.000", 750000, true, "Bar / Club", "Garantia Fija",
            "Solista versátil de pop/rock acústico ideal para bares, terrazas y eventos corporativos íntimos.",
            "https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(5, 2, "The Black Notes", "Banda completa", "Pop",
            Arrays.asList("Pop", "Jazz", "Hip-Hop"), "Bogotá", 4.7, 89,
            "budget", "$800.000", 800000, false, "Corporativo", "Evento Patrocinado",
            "Ensamble moderno de pop, neo-soul y jazz contemporáneo con arreglos elegantes para eventos exclusivos.",
            "https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(6, 2, "La Voz del Sur", "Dúo", "Folclor",
            Arrays.asList("Folclor", "Acústico", "Vallenato"), "Cali", 4.9, 87,
            "estandar", "$1.100.000", 1100000, true, "Festival", "Garantia Fija",
            "Dúo vocal e instrumental que fusiona ritmos del Pacífico y los Andes colombianos con sonoridades actuales.",
            "https://images.unsplash.com/photo-1501386761578-eac5c94b800a?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(7, 2, "Ritmo Latino", "Banda completa", "Salsa",
            Arrays.asList("Salsa", "Pop", "Cumbia"), "Medellín", 4.8, 107,
            "premium", "$2.400.000", 2400000, true, "Evento Privado", "Garantia Fija",
            "Agrupación bailable de alto impacto con sección de vientos completa y repertorio crossover.",
            "https://images.unsplash.com/photo-1459749411175-04bf5292ceea?auto=format&fit=crop&w=800&q=80"));

        MUSICOS_FALLBACK.add(new Musico(8, 2, "Kroma DJ Live", "DJ", "Electrónica",
            Arrays.asList("Electrónica", "Hip-Hop", "Pop"), "Cartagena", 4.9, 134,
            "headline", "$5.500.000", 5500000, true, "Festival", "Evento Patrocinado",
            "Productor y DJ set híbrido con percusión en vivo y visuales sincronizados para clubes y festivales.",
            "https://images.unsplash.com/photo-1571266028243-3716f02d2d2e?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(1, "Cantina 15", "Bar", "Bogotá", "Zona T, Bogotá D.C.", 1200, "masivo",
            Arrays.asList("Merengue", "Música Popular", "Vallenato", "Salsa"), "Garantía Fija",
            Arrays.asList("Sistema de Sonido", "Iluminación", "Escenario", "Camerino", "Parqueadero"),
            "Escenario de gran formato en el corazón de Bogotá con producción técnica completa para conciertos masivos.",
            "https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(2, "Kraken Bar Rock", "Bar", "Chía", "Centro Histórico, Chía", 299, "mediano",
            Arrays.asList("Acústico", "Rock", "Indie", "Metal"), "Porcentaje de Taquilla",
            Arrays.asList("Backline", "Sistema de Sonido", "Escenario", "Iluminación"),
            "Templo del rock y la música independiente en la sabana con acústica tratada y backline profesional.",
            "https://images.unsplash.com/photo-1566737236500-c8ac43014a67?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(3, "The Grange Records", "Bar", "Bogotá", "Chapinero, Bogotá D.C.", 120, "mediano",
            Arrays.asList("Metal", "Pop", "Rock Alternativo", "Jazz"), "Autogestión del Artista",
            Arrays.asList("Backline", "Sistema de Sonido", "Camerino"),
            "Espacio íntimo tipo estudio-bar en Chapinero ideal para lanzamientos, sesiones en vivo y bandas emergentes.",
            "https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(4, "La Troja Salsa Bar", "Bar", "Barranquilla", "Calle 74, Barranquilla", 350, "mediano",
            Arrays.asList("Salsa", "Cumbia", "Vallenato", "Merengue"), "Garantía Fija",
            Arrays.asList("Sistema de Sonido", "Iluminación", "Escenario"),
            "Ícono cultural y musical de Barranquilla reconocido por su energía salsera y público conocedor.",
            "https://images.unsplash.com/photo-1545128485-c400e7702796?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(5, "Armando Records", "Club", "Bogotá", "Zona Rosa, Bogotá D.C.", 650, "masivo",
            Arrays.asList("Electrónica", "Indie", "Pop", "Hip-Hop"), "Evento Patrocinado",
            Arrays.asList("Sistema de Sonido", "Iluminación", "Escenario", "Camerino"),
            "Club referente de la escena alternativa y electrónica en Bogotá con terraza y sala principal.",
            "https://images.unsplash.com/photo-1574391884720-bbc3740c59d1?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(6, "Club 57", "Club", "Medellín", "El Poblado, Medellín", 280, "mediano",
            Arrays.asList("Electrónica", "Hip-Hop", "Pop"), "Porcentaje de Taquilla",
            Arrays.asList("Sistema de Sonido", "Iluminación", "Camerino", "Parqueadero"),
            "Club nocturno en El Poblado equipado con sonido Funktion-One y programación continua de artistas.",
            "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(7, "El Bembe", "Bar", "Cartagena", "Getsemaní, Cartagena", 180, "mediano",
            Arrays.asList("Salsa", "Cumbia", "Jazz", "Acústico"), "Propinas o Donaciones",
            Arrays.asList("Backline", "Sistema de Sonido", "Iluminación"),
            "Rincón bohemio en Getsemaní con música en vivo todas las noches y ambiente caribeño.",
            "https://images.unsplash.com/photo-1504680177321-2e6a879aac86?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(8, "El Refugio Sonoro", "Bar", "Bogotá", "Chapinero Central, Bogotá", 140, "mediano",
            Arrays.asList("Acústico", "Rock Alternativo", "Indie", "Jazz"), "Alquiler del Espacio",
            Arrays.asList("Backline", "Sistema de Sonido", "Escenario"),
            "Foro cultural independiente con excelente acústica para cantautores y propuestas alternativas.",
            "https://images.unsplash.com/photo-1525201548942-d8732f6617a0?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(9, "Matik-Matik", "Club", "Bogotá", "Chapinero, Bogotá D.C.", 150, "mediano",
            Arrays.asList("Jazz", "Electrónica", "Cumbia", "Indie"), "Porcentaje de Taquilla",
            Arrays.asList("Backline", "Sistema de Sonido", "Iluminación", "Escenario"),
            "Laboratorio sonoro legendario para la música experimental, jazz fusión y ritmos tropicales.",
            "https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?auto=format&fit=crop&w=800&q=80"));

        VENUES_FALLBACK.add(new Venue(10, "La Pérgola Clandestina", "Club", "Cali", "Centro, Cali", 700, "masivo",
            Arrays.asList("Salsa", "Electrónica", "Hip-Hop", "Pop"), "Evento Patrocinado",
            Arrays.asList("Sistema de Sonido", "Iluminación", "Escenario", "Camerino", "Parqueadero"),
            "Multiespacio icónico en Cali con varias salas al aire libre para grandes fiestas y showcases.",
            "https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?auto=format&fit=crop&w=800&q=80"));
    }

    public List<Musico> listarTodos() {
        List<Musico> lista = new ArrayList<>();
        String sql = "SELECT * FROM musico ORDER BY id_musico ASC";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String gStr = rs.getString("generos_lista");
                List<String> gList = Arrays.stream(gStr.split(",")).map(String::trim).collect(Collectors.toList());
                lista.add(new Musico(
                    rs.getInt("id_musico"),
                    rs.getInt("id_usuario"),
                    rs.getString("nombre_artistico"),
                    rs.getString("tipo"),
                    rs.getString("genero"),
                    gList,
                    rs.getString("ciudad"),
                    rs.getDouble("rating"),
                    rs.getInt("total_resenas"),
                    rs.getString("presupuesto_rango"),
                    rs.getString("precio_formateado"),
                    rs.getInt("precio_base"),
                    rs.getBoolean("disponible"),
                    rs.getString("tipo_evento"),
                    rs.getString("modelo_contratacion"),
                    rs.getString("bio"),
                    rs.getString("foto_url")
                ));
            }
            if (!lista.isEmpty()) {
                System.out.println("[PostgreSQL] Cargados " + lista.size() + " artistas desde soundlink_db.");
                return lista;
            }
        } catch (Exception e) {
            System.err.println("[SoundLink] Usando catalogo de artistas en memoria (PostgreSQL no conectado): " + e.getMessage());
        }
        return new ArrayList<>(MUSICOS_FALLBACK);
    }

    public List<Venue> listarVenues() {
        List<Venue> lista = new ArrayList<>();
        String sql = "SELECT * FROM venue ORDER BY id_venue ASC";
        try (Connection conn = ConexionBD.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                List<String> gList = Arrays.stream(rs.getString("generos_lista").split(",")).map(String::trim).collect(Collectors.toList());
                List<String> eList = Arrays.stream(rs.getString("equipamiento_lista").split(",")).map(String::trim).collect(Collectors.toList());
                lista.add(new Venue(
                    rs.getInt("id_venue"),
                    rs.getString("nombre"),
                    rs.getString("tipo"),
                    rs.getString("ciudad"),
                    rs.getString("ubicacion"),
                    rs.getInt("aforo"),
                    rs.getString("categoria_aforo"),
                    gList,
                    rs.getString("modalidad"),
                    eList,
                    rs.getString("descripcion"),
                    rs.getString("foto_url")
                ));
            }
            if (!lista.isEmpty()) {
                System.out.println("[PostgreSQL] Cargados " + lista.size() + " venues desde soundlink_db.");
                return lista;
            }
        } catch (Exception e) {
            System.err.println("[SoundLink] Usando catalogo de venues en memoria (PostgreSQL no conectado): " + e.getMessage());
        }
        return new ArrayList<>(VENUES_FALLBACK);
    }

    public List<Musico> filtrarPorCiudad(String ciudad) {
        if (ciudad == null || ciudad.isEmpty()) return listarTodos();
        return listarTodos().stream()
                .filter(m -> m.getCiudad().equalsIgnoreCase(ciudad))
                .collect(Collectors.toList());
    }

    public List<Musico> filtrarPorGenero(String genero) {
        if (genero == null || genero.isEmpty()) return listarTodos();
        return listarTodos().stream()
                .filter(m -> m.getGeneros().stream().anyMatch(g -> g.equalsIgnoreCase(genero)))
                .collect(Collectors.toList());
    }
}
