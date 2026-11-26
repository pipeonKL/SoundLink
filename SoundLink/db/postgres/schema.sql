-- ============================================================
-- BASE DE DATOS POSTGRESQL: soundlink_db
-- Alineada con el Modelo ER de SoundLink + Catalogo Web
-- ============================================================

-- Ejecuta primero en pgAdmin o psql si no existe la BD:
-- CREATE DATABASE soundlink_db WITH ENCODING 'UTF8';

DROP TABLE IF EXISTS contratacion CASCADE;
DROP TABLE IF EXISTS resena CASCADE;
DROP TABLE IF EXISTS solicitud CASCADE;
DROP TABLE IF EXISTS servicio CASCADE;
DROP TABLE IF EXISTS calendario CASCADE;
DROP TABLE IF EXISTS musico CASCADE;
DROP TABLE IF EXISTS agrupacion CASCADE;
DROP TABLE IF EXISTS venue CASCADE;
DROP TABLE IF EXISTS usuario CASCADE;

-- 1. ENTIDAD USUARIO (Modelo ER)
CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    rol VARCHAR(60) NOT NULL DEFAULT 'Cliente / Venue',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. ENTIDAD MUSICO (Modelo ER + atributos de catalogo)
CREATE TABLE musico (
    id_musico SERIAL PRIMARY KEY,
    id_usuario INT REFERENCES usuario(id_usuario) ON DELETE SET NULL,
    nombre_artistico VARCHAR(150) NOT NULL,
    tipo VARCHAR(60) NOT NULL,
    genero VARCHAR(80) NOT NULL,
    generos_lista VARCHAR(255) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    rating NUMERIC(2,1) DEFAULT 4.8,
    total_resenas INT DEFAULT 0,
    presupuesto_rango VARCHAR(40) NOT NULL,
    precio_formateado VARCHAR(40) NOT NULL,
    precio_base INT NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,
    tipo_evento VARCHAR(80),
    modelo_contratacion VARCHAR(80),
    bio TEXT,
    foto_url TEXT
);

-- 3. ENTIDAD SERVICIO (Modelo ER)
CREATE TABLE servicio (
    id_servicio SERIAL PRIMARY KEY,
    id_musico INT NOT NULL REFERENCES musico(id_musico) ON DELETE CASCADE,
    nombre VARCHAR(180) NOT NULL,
    duracion VARCHAR(50) NOT NULL,
    precio NUMERIC(12,2) NOT NULL,
    precio_formateado VARCHAR(40) NOT NULL
);

-- 4. ENTIDAD SOLICITUD (Modelo ER)
CREATE TABLE solicitud (
    id_solicitud SERIAL PRIMARY KEY,
    id_usuario INT REFERENCES usuario(id_usuario) ON DELETE SET NULL,
    id_musico INT REFERENCES musico(id_musico) ON DELETE SET NULL,
    nombre_destino VARCHAR(150) NOT NULL,
    fecha_evento DATE NOT NULL,
    precio_ofertado NUMERIC(12,2) DEFAULT 0,
    mensaje TEXT,
    estado VARCHAR(40) NOT NULL DEFAULT 'Pendiente',
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. ENTIDAD CONTRATACION (Modelo ER)
CREATE TABLE contratacion (
    id_contratacion SERIAL PRIMARY KEY,
    id_solicitud INT NOT NULL REFERENCES solicitud(id_solicitud) ON DELETE CASCADE,
    precio_acordado NUMERIC(12,2) NOT NULL,
    estado VARCHAR(40) NOT NULL DEFAULT 'Confirmada'
);

-- 6. ENTIDAD RESENA (Modelo ER)
CREATE TABLE resena (
    id_resena SERIAL PRIMARY KEY,
    id_usuario INT REFERENCES usuario(id_usuario) ON DELETE SET NULL,
    id_musico INT NOT NULL REFERENCES musico(id_musico) ON DELETE CASCADE,
    autor VARCHAR(120) NOT NULL,
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT NOT NULL,
    fecha VARCHAR(40) NOT NULL
);

-- 7. ENTIDAD VENUE (Catalogo de escenarios)
CREATE TABLE venue (
    id_venue SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    tipo VARCHAR(40) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    ubicacion VARCHAR(150) NOT NULL,
    aforo INT NOT NULL,
    categoria_aforo VARCHAR(40) NOT NULL,
    generos_lista VARCHAR(255) NOT NULL,
    modalidad VARCHAR(80) NOT NULL,
    equipamiento_lista VARCHAR(255) NOT NULL,
    descripcion TEXT,
    foto_url TEXT
);

-- 8. ENTIDAD AGRUPACION (Diagrama de Paquetes)
CREATE TABLE agrupacion (
    id_agrupacion SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    genero_principal VARCHAR(80) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    numero_integrantes INT NOT NULL,
    integrantes_lista TEXT NOT NULL
);

-- 9. ENTIDAD CALENDARIO (Diagrama de Paquetes)
CREATE TABLE calendario (
    id_calendario SERIAL PRIMARY KEY,
    id_musico INT NOT NULL REFERENCES musico(id_musico) ON DELETE CASCADE,
    mes_actual VARCHAR(50) NOT NULL,
    dias_disponibles VARCHAR(120) NOT NULL,
    dias_ocupados VARCHAR(120) NOT NULL
);

-- ============================================================
-- DATOS SEMILLA INICIALES (SEED)
-- ============================================================

INSERT INTO usuario (nombre, correo, contrasena, rol) VALUES
('Admin SoundLink', 'admin@soundlink.com.co', '123456', 'Administrador'),
('Carlos Mendoza', 'soncaribe@soundlink.com.co', '123456', 'Mánager / Agrupación'),
('La Troja Producciones', 'eventos@latroja.com.co', '123456', 'Cliente / Venue');

INSERT INTO musico (id_usuario, nombre_artistico, tipo, genero, generos_lista, ciudad, rating, total_resenas, presupuesto_rango, precio_formateado, precio_base, disponible, tipo_evento, modelo_contratacion, bio, foto_url) VALUES
(2, 'Son Caribe', 'Banda completa', 'Salsa', 'Salsa, Cumbia, Folclor', 'Barranquilla', 4.9, 142, 'estandar', '$1.200.000', 1200000, TRUE, 'Bar / Club', 'Garantia Fija', 'Orquesta caribeña con más de 12 años llevando salsa brava y fusión tropical a los mejores escenarios del país.', 'https://images.unsplash.com/photo-1511192336575-5a79af67a629?auto=format&fit=crop&w=800&q=80'),
(2, 'Los Eternos', 'Banda completa', 'Rock', 'Rock, Indie Rock, Rock Alternativo', 'Bogotá', 4.9, 120, 'estandar', '$1.500.000', 1500000, TRUE, 'Festival', 'Porcentaje de Taquilla', 'Banda bogotana de rock alternativo con sonido potente, repertorio propio y clásicos en español e inglés.', 'https://images.unsplash.com/photo-1498038432885-c6f3f1b912ee?auto=format&fit=crop&w=800&q=80'),
(2, 'María Gómez', 'Solista', 'Vallenato', 'Vallenato, Acústico, Pop', 'Medellín', 4.8, 98, 'estandar', '$900.000', 900000, TRUE, 'Evento Privado', 'Garantia Fija', 'Cantautora e intérprete de vallenato clásico y romántico con formato acústico o parranda completa.', 'https://images.unsplash.com/photo-1516280440614-37939bbacd81?auto=format&fit=crop&w=800&q=80'),
(2, 'Juan Torres', 'Solista', 'Pop', 'Pop, Rock, Acústico', 'Bogotá', 4.9, 115, 'budget', '$750.000', 750000, TRUE, 'Bar / Club', 'Garantia Fija', 'Solista versátil de pop/rock acústico ideal para bares, terrazas y eventos corporativos íntimos.', 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=800&q=80'),
(2, 'The Black Notes', 'Banda completa', 'Pop', 'Pop, Jazz, Hip-Hop', 'Bogotá', 4.7, 89, 'budget', '$800.000', 800000, FALSE, 'Corporativo', 'Evento Patrocinado', 'Ensamble moderno de pop, neo-soul y jazz contemporáneo con arreglos elegantes para eventos exclusivos.', 'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?auto=format&fit=crop&w=800&q=80'),
(2, 'La Voz del Sur', 'Dúo', 'Folclor', 'Folclor, Acústico, Vallenato', 'Cali', 4.9, 87, 'estandar', '$1.100.000', 1100000, TRUE, 'Festival', 'Garantia Fija', 'Dúo vocal e instrumental que fusiona ritmos del Pacífico y los Andes colombianos con sonoridades actuales.', 'https://images.unsplash.com/photo-1501386761578-eac5c94b800a?auto=format&fit=crop&w=800&q=80'),
(2, 'Ritmo Latino', 'Banda completa', 'Salsa', 'Salsa, Pop, Cumbia', 'Medellín', 4.8, 107, 'premium', '$2.400.000', 2400000, TRUE, 'Evento Privado', 'Garantia Fija', 'Agrupación bailable de alto impacto con sección de vientos completa y repertorio crossover.', 'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?auto=format&fit=crop&w=800&q=80'),
(2, 'Kroma DJ Live', 'DJ', 'Electrónica', 'Electrónica, Hip-Hop, Pop', 'Cartagena', 4.9, 134, 'headline', '$5.500.000', 5500000, TRUE, 'Festival', 'Evento Patrocinado', 'Productor y DJ set híbrido con percusión en vivo y visuales sincronizados para clubes y festivales.', 'https://images.unsplash.com/photo-1571266028243-3716f02d2d2e?auto=format&fit=crop&w=800&q=80');

INSERT INTO venue (nombre, tipo, ciudad, ubicacion, aforo, categoria_aforo, generos_lista, modalidad, equipamiento_lista, descripcion, foto_url) VALUES
('Cantina 15', 'Bar', 'Bogotá', 'Zona T, Bogotá D.C.', 1200, 'masivo', 'Merengue, Música Popular, Vallenato, Salsa', 'Garantía Fija', 'Sistema de Sonido, Iluminación, Escenario, Camerino, Parqueadero', 'Escenario de gran formato en el corazón de Bogotá con producción técnica completa para conciertos masivos.', 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=800&q=80'),
('Kraken Bar Rock', 'Bar', 'Chía', 'Centro Histórico, Chía', 299, 'mediano', 'Acústico, Rock, Indie, Metal', 'Porcentaje de Taquilla', 'Backline, Sistema de Sonido, Escenario, Iluminación', 'Templo del rock y la música independiente en la sabana con acústica tratada y backline profesional.', 'https://images.unsplash.com/photo-1566737236500-c8ac43014a67?auto=format&fit=crop&w=800&q=80'),
('The Grange Records', 'Bar', 'Bogotá', 'Chapinero, Bogotá D.C.', 120, 'mediano', 'Metal, Pop, Rock Alternativo, Jazz', 'Autogestión del Artista', 'Backline, Sistema de Sonido, Camerino', 'Espacio íntimo tipo estudio-bar en Chapinero ideal para lanzamientos, sesiones en vivo y bandas emergentes.', 'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?auto=format&fit=crop&w=800&q=80'),
('La Troja Salsa Bar', 'Bar', 'Barranquilla', 'Calle 74, Barranquilla', 350, 'mediano', 'Salsa, Cumbia, Vallenato, Merengue', 'Garantía Fija', 'Sistema de Sonido, Iluminación, Escenario', 'Ícono cultural y musical de Barranquilla reconocido por su energía salsera y público conocedor.', 'https://images.unsplash.com/photo-1545128485-c400e7702796?auto=format&fit=crop&w=800&q=80'),
('Armando Records', 'Club', 'Bogotá', 'Zona Rosa, Bogotá D.C.', 650, 'masivo', 'Electrónica, Indie, Pop, Hip-Hop', 'Evento Patrocinado', 'Sistema de Sonido, Iluminación, Escenario, Camerino', 'Club referente de la escena alternativa y electrónica en Bogotá con terraza y sala principal.', 'https://images.unsplash.com/photo-1574391884720-bbc3740c59d1?auto=format&fit=crop&w=800&q=80'),
('Club 57', 'Club', 'Medellín', 'El Poblado, Medellín', 280, 'mediano', 'Electrónica, Hip-Hop, Pop', 'Porcentaje de Taquilla', 'Sistema de Sonido, Iluminación, Camerino, Parqueadero', 'Club nocturno en El Poblado equipado con sonido Funktion-One y programación continua de artistas.', 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?auto=format&fit=crop&w=800&q=80'),
('El Bembe', 'Bar', 'Cartagena', 'Getsemaní, Cartagena', 180, 'mediano', 'Salsa, Cumbia, Jazz, Acústico', 'Propinas o Donaciones', 'Backline, Sistema de Sonido, Iluminación', 'Rincón bohemio en Getsemaní con música en vivo todas las noches y ambiente caribeño.', 'https://images.unsplash.com/photo-1504680177321-2e6a879aac86?auto=format&fit=crop&w=800&q=80'),
('El Refugio Sonoro', 'Bar', 'Bogotá', 'Chapinero Central, Bogotá', 140, 'mediano', 'Acústico, Rock Alternativo, Indie, Jazz', 'Alquiler del Espacio', 'Backline, Sistema de Sonido, Escenario', 'Foro cultural independiente con excelente acústica para cantautores y propuestas alternativas.', 'https://images.unsplash.com/photo-1525201548942-d8732f6617a0?auto=format&fit=crop&w=800&q=80'),
('Matik-Matik', 'Club', 'Bogotá', 'Chapinero, Bogotá D.C.', 150, 'mediano', 'Jazz, Electrónica, Cumbia, Indie', 'Porcentaje de Taquilla', 'Backline, Sistema de Sonido, Iluminación, Escenario', 'Laboratorio sonoro legendario para la música experimental, jazz fusión y ritmos tropicales.', 'https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?auto=format&fit=crop&w=800&q=80'),
('La Pérgola Clandestina', 'Club', 'Cali', 'Centro, Cali', 700, 'masivo', 'Salsa, Electrónica, Hip-Hop, Pop', 'Evento Patrocinado', 'Sistema de Sonido, Iluminación, Escenario, Camerino, Parqueadero', 'Multiespacio icónico en Cali con varias salas al aire libre para grandes fiestas y showcases.', 'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?auto=format&fit=crop&w=800&q=80');

INSERT INTO servicio (id_musico, nombre, duracion, precio, precio_formateado) VALUES
(1, 'Presentación en vivo (2 sets de 45 min)', '90 min', 1200000, '$1.200.000'),
(1, 'Show evento privado / corporativo', '2 horas', 2000000, '$2.000.000'),
(2, 'Concierto festival / banda completa', '90 min', 1500000, '$1.500.000'),
(3, 'Parranda vallenata acústica', '2 horas', 900000, '$900.000');

INSERT INTO resena (id_usuario, id_musico, autor, calificacion, comentario, fecha) VALUES
(3, 1, 'La Troja Producciones', 5, 'Excelente puntualidad, sonido impecable y gran conexión con el público asistente.', '15 Oct 2026'),
(3, 2, 'Eventos Caribe S.A.', 5, 'Cumplieron con todo el rider técnico y superaron nuestras expectativas.', '02 Nov 2026');

INSERT INTO agrupacion (nombre, genero_principal, ciudad, numero_integrantes, integrantes_lista) VALUES
('Son Caribe', 'Salsa', 'Barranquilla', 8, 'Carlos Mendoza (Voz), Andrés Pineda (Piano), Luis Orozco (Congas), Sofía Díaz (Trompeta)'),
('Los Eternos', 'Rock', 'Bogotá', 4, 'Mateo Rojas (Voz/Guitarra), Daniela Cruz (Bajo), Julián Soto (Batería), Camila Vélez (Teclados)');

INSERT INTO calendario (id_musico, mes_actual, dias_disponibles, dias_ocupados) VALUES
(1, 'Diciembre 2026', '4,5,11,12,18,19,26,27', '6,13,20,24,31'),
(2, 'Diciembre 2026', '4,5,11,12,18,19,26,27', '6,13,20,24,31');
