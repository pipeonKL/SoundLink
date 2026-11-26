package com.soundlink.entidades;

import java.io.Serializable;
import java.util.List;

public class Agrupacion implements Serializable {
    private int idAgrupacion;
    private String nombre;
    private String generoPrincipal;
    private String ciudad;
    private int numeroIntegrantes;
    private List<String> integrantes;

    public Agrupacion() {}

    public Agrupacion(int idAgrupacion, String nombre, String generoPrincipal, String ciudad, int numeroIntegrantes, List<String> integrantes) {
        this.idAgrupacion = idAgrupacion;
        this.nombre = nombre;
        this.generoPrincipal = generoPrincipal;
        this.ciudad = ciudad;
        this.numeroIntegrantes = numeroIntegrantes;
        this.integrantes = integrantes;
    }

    public int getIdAgrupacion() { return idAgrupacion; }
    public void setIdAgrupacion(int idAgrupacion) { this.idAgrupacion = idAgrupacion; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getGeneroPrincipal() { return generoPrincipal; }
    public void setGeneroPrincipal(String generoPrincipal) { this.generoPrincipal = generoPrincipal; }
    public String getCiudad() { return ciudad; }
    public void setCiudad(String ciudad) { this.ciudad = ciudad; }
    public int getNumeroIntegrantes() { return numeroIntegrantes; }
    public void setNumeroIntegrantes(int numeroIntegrantes) { this.numeroIntegrantes = numeroIntegrantes; }
    public List<String> getIntegrantes() { return integrantes; }
    public void setIntegrantes(List<String> integrantes) { this.integrantes = integrantes; }
}
