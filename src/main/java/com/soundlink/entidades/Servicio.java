package com.soundlink.entidades;

import java.io.Serializable;

public class Servicio implements Serializable {
    private int idServicio;
    private int idMusico;
    private String nombre;
    private String duracion;
    private double precio;
    private String precioFormateado;

    public Servicio() {}

    public Servicio(int idServicio, int idMusico, String nombre, String duracion, double precio, String precioFormateado) {
        this.idServicio = idServicio;
        this.idMusico = idMusico;
        this.nombre = nombre;
        this.duracion = duracion;
        this.precio = precio;
        this.precioFormateado = precioFormateado;
    }

    public int getIdServicio() { return idServicio; }
    public void setIdServicio(int idServicio) { this.idServicio = idServicio; }
    public int getIdMusico() { return idMusico; }
    public void setIdMusico(int idMusico) { this.idMusico = idMusico; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getDuracion() { return duracion; }
    public void setDuracion(String duracion) { this.duracion = duracion; }
    public double getPrecio() { return precio; }
    public void setPrecio(double precio) { this.precio = precio; }
    public String getPrecioFormateado() { return precioFormateado; }
    public void setPrecioFormateado(String precioFormateado) { this.precioFormateado = precioFormateado; }
}
