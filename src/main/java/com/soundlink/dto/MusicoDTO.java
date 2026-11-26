package com.soundlink.dto;

import java.io.Serializable;

public class MusicoDTO implements Serializable {
    private int idMusico;
    private String nombreArtistico;
    private String genero;
    private String ciudad;
    private double rating;
    private String precioFormateado;
    private boolean disponible;

    public MusicoDTO(int idMusico, String nombreArtistico, String genero, String ciudad, double rating, String precioFormateado, boolean disponible) {
        this.idMusico = idMusico;
        this.nombreArtistico = nombreArtistico;
        this.genero = genero;
        this.ciudad = ciudad;
        this.rating = rating;
        this.precioFormateado = precioFormateado;
        this.disponible = disponible;
    }

    public int getIdMusico() { return idMusico; }
    public String getNombreArtistico() { return nombreArtistico; }
    public String getGenero() { return genero; }
    public String getCiudad() { return ciudad; }
    public double getRating() { return rating; }
    public String getPrecioFormateado() { return precioFormateado; }
    public boolean isDisponible() { return disponible; }
}
