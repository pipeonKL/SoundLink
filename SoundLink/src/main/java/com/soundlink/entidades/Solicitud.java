package com.soundlink.entidades;

import java.io.Serializable;

public class Solicitud implements Serializable {
    private int idSolicitud;
    private int idUsuario;
    private int idMusico;
    private String nombreDestino;
    private String fechaEvento;
    private double precioOfertado;
    private String mensaje;
    private String estado;

    public Solicitud() {}

    public Solicitud(int idSolicitud, int idUsuario, int idMusico, String nombreDestino, String fechaEvento, double precioOfertado, String mensaje, String estado) {
        this.idSolicitud = idSolicitud;
        this.idUsuario = idUsuario;
        this.idMusico = idMusico;
        this.nombreDestino = nombreDestino;
        this.fechaEvento = fechaEvento;
        this.precioOfertado = precioOfertado;
        this.mensaje = mensaje;
        this.estado = estado;
    }

    public int getIdSolicitud() { return idSolicitud; }
    public void setIdSolicitud(int idSolicitud) { this.idSolicitud = idSolicitud; }
    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }
    public int getIdMusico() { return idMusico; }
    public void setIdMusico(int idMusico) { this.idMusico = idMusico; }
    public String getNombreDestino() { return nombreDestino; }
    public void setNombreDestino(String nombreDestino) { this.nombreDestino = nombreDestino; }
    public String getFechaEvento() { return fechaEvento; }
    public void setFechaEvento(String fechaEvento) { this.fechaEvento = fechaEvento; }
    public double getPrecioOfertado() { return precioOfertado; }
    public void setPrecioOfertado(double precioOfertado) { this.precioOfertado = precioOfertado; }
    public String getMensaje() { return mensaje; }
    public void setMensaje(String mensaje) { this.mensaje = mensaje; }
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}
