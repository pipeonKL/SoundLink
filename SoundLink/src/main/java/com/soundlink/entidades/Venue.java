package com.soundlink.entidades;

import java.io.Serializable;
import java.util.List;

public class Venue implements Serializable {
    private int idVenue;
    private String nombre;
    private String tipo;
    private String ciudad;
    private String ubicacion;
    private int aforo;
    private String categoriaAforo;
    private List<String> generos;
    private String modalidad;
    private List<String> equipamiento;
    private String descripcion;
    private String fotoUrl;

    public Venue() {}

    public Venue(int idVenue, String nombre, String tipo, String ciudad, String ubicacion,
                 int aforo, String categoriaAforo, List<String> generos, String modalidad,
                 List<String> equipamiento, String descripcion, String fotoUrl) {
        this.idVenue = idVenue;
        this.nombre = nombre;
        this.tipo = tipo;
        this.ciudad = ciudad;
        this.ubicacion = ubicacion;
        this.aforo = aforo;
        this.categoriaAforo = categoriaAforo;
        this.generos = generos;
        this.modalidad = modalidad;
        this.equipamiento = equipamiento;
        this.descripcion = descripcion;
        this.fotoUrl = fotoUrl;
    }

    public int getIdVenue() { return idVenue; }
    public void setIdVenue(int idVenue) { this.idVenue = idVenue; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    public String getCiudad() { return ciudad; }
    public void setCiudad(String ciudad) { this.ciudad = ciudad; }
    public String getUbicacion() { return ubicacion; }
    public void setUbicacion(String ubicacion) { this.ubicacion = ubicacion; }
    public int getAforo() { return aforo; }
    public void setAforo(int aforo) { this.aforo = aforo; }
    public String getCategoriaAforo() { return categoriaAforo; }
    public void setCategoriaAforo(String categoriaAforo) { this.categoriaAforo = categoriaAforo; }
    public List<String> getGeneros() { return generos; }
    public void setGeneros(List<String> generos) { this.generos = generos; }
    public String getGenerosTexto() { return generos != null ? String.join(", ", generos) : ""; }
    public String getModalidad() { return modalidad; }
    public void setModalidad(String modalidad) { this.modalidad = modalidad; }
    public List<String> getEquipamiento() { return equipamiento; }
    public void setEquipamiento(List<String> equipamiento) { this.equipamiento = equipamiento; }
    public String getEquipamientoTexto() { return equipamiento != null ? String.join(", ", equipamiento) : ""; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getFotoUrl() { return fotoUrl; }
    public void setFotoUrl(String fotoUrl) { this.fotoUrl = fotoUrl; }
}
