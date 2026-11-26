package com.soundlink.dto;

import java.io.Serializable;

public class AgrupacionDTO implements Serializable {
    private int idAgrupacion;
    private String nombre;
    private String generoPrincipal;
    private String ciudad;
    private int integrantes;

    public AgrupacionDTO(int idAgrupacion, String nombre, String generoPrincipal, String ciudad, int integrantes) {
        this.idAgrupacion = idAgrupacion;
        this.nombre = nombre;
        this.generoPrincipal = generoPrincipal;
        this.ciudad = ciudad;
        this.integrantes = integrantes;
    }

    public int getIdAgrupacion() { return idAgrupacion; }
    public String getNombre() { return nombre; }
    public String getGeneroPrincipal() { return generoPrincipal; }
    public String getCiudad() { return ciudad; }
    public int getIntegrantes() { return integrantes; }
}
