package com.soundlink.entidades;

import java.io.Serializable;
import java.util.List;

public class Musico implements Serializable {
    private int idMusico;
    private int idUsuario;
    private String nombreArtistico;
    private String tipo;
    private String genero;
    private List<String> generos;
    private String ciudad;
    private double rating;
    private int totalResenas;
    private String presupuestoRango;
    private String precioFormateado;
    private int precioBase;
    private boolean disponible;
    private String tipoEvento;
    private String modeloContratacion;
    private String bio;
    private String fotoUrl;

    public Musico() {}

    public Musico(int idMusico, int idUsuario, String nombreArtistico, String tipo, String genero,
                  List<String> generos, String ciudad, double rating, int totalResenas,
                  String presupuestoRango, String precioFormateado, int precioBase,
                  boolean disponible, String tipoEvento, String modeloContratacion,
                  String bio, String fotoUrl) {
        this.idMusico = idMusico;
        this.idUsuario = idUsuario;
        this.nombreArtistico = nombreArtistico;
        this.tipo = tipo;
        this.genero = genero;
        this.generos = generos;
        this.ciudad = ciudad;
        this.rating = rating;
        this.totalResenas = totalResenas;
        this.presupuestoRango = presupuestoRango;
        this.precioFormateado = precioFormateado;
        this.precioBase = precioBase;
        this.disponible = disponible;
        this.tipoEvento = tipoEvento;
        this.modeloContratacion = modeloContratacion;
        this.bio = bio;
        this.fotoUrl = fotoUrl;
    }

    public int getIdMusico() { return idMusico; }
    public void setIdMusico(int idMusico) { this.idMusico = idMusico; }
    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }
    public String getNombreArtistico() { return nombreArtistico; }
    public void setNombreArtistico(String nombreArtistico) { this.nombreArtistico = nombreArtistico; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    public String getGenero() { return genero; }
    public void setGenero(String genero) { this.genero = genero; }
    public List<String> getGeneros() { return generos; }
    public void setGeneros(List<String> generos) { this.generos = generos; }
    public String getGenerosTexto() { return generos != null ? String.join(", ", generos) : ""; }
    public String getCiudad() { return ciudad; }
    public void setCiudad(String ciudad) { this.ciudad = ciudad; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }
    public int getTotalResenas() { return totalResenas; }
    public void setTotalResenas(int totalResenas) { this.totalResenas = totalResenas; }
    public String getPresupuestoRango() { return presupuestoRango; }
    public void setPresupuestoRango(String presupuestoRango) { this.presupuestoRango = presupuestoRango; }
    public String getPrecioFormateado() { return precioFormateado; }
    public void setPrecioFormateado(String precioFormateado) { this.precioFormateado = precioFormateado; }
    public int getPrecioBase() { return precioBase; }
    public void setPrecioBase(int precioBase) { this.precioBase = precioBase; }
    public boolean isDisponible() { return disponible; }
    public void setDisponible(boolean disponible) { this.disponible = disponible; }
    public String getTipoEvento() { return tipoEvento; }
    public void setTipoEvento(String tipoEvento) { this.tipoEvento = tipoEvento; }
    public String getModeloContratacion() { return modeloContratacion; }
    public void setModeloContratacion(String modeloContratacion) { this.modeloContratacion = modeloContratacion; }
    public String getBio() { return bio; }
    public void setBio(String bio) { this.bio = bio; }
    public String getFotoUrl() { return fotoUrl; }
    public void setFotoUrl(String fotoUrl) { this.fotoUrl = fotoUrl; }
}
