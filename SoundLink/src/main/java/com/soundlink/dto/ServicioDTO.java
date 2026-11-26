package com.soundlink.dto;

import java.io.Serializable;

public class ServicioDTO implements Serializable {
    private int idServicio;
    private String nombre;
    private String duracion;
    private String precioFormateado;

    public ServicioDTO(int idServicio, String nombre, String duracion, String precioFormateado) {
        this.idServicio = idServicio;
        this.nombre = nombre;
        this.duracion = duracion;
        this.precioFormateado = precioFormateado;
    }

    public int getIdServicio() { return idServicio; }
    public String getNombre() { return nombre; }
    public String getDuracion() { return duracion; }
    public String getPrecioFormateado() { return precioFormateado; }
}
