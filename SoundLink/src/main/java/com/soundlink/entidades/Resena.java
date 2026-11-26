package com.soundlink.entidades;

import java.io.Serializable;

public class Resena implements Serializable {
    private int idResena;
    private int idUsuario;
    private int idMusico;
    private String autor;
    private int calificacion;
    private String comentario;
    private String fecha;

    public Resena() {}

    public Resena(int idResena, int idUsuario, int idMusico, String autor, int calificacion, String comentario, String fecha) {
        this.idResena = idResena;
        this.idUsuario = idUsuario;
        this.idMusico = idMusico;
        this.autor = autor;
        this.calificacion = calificacion;
        this.comentario = comentario;
        this.fecha = fecha;
    }

    public int getIdResena() { return idResena; }
    public void setIdResena(int idResena) { this.idResena = idResena; }
    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }
    public int getIdMusico() { return idMusico; }
    public void setIdMusico(int idMusico) { this.idMusico = idMusico; }
    public String getAutor() { return autor; }
    public void setAutor(String autor) { this.autor = autor; }
    public int getCalificacion() { return calificacion; }
    public void setCalificacion(int calificacion) { this.calificacion = calificacion; }
    public String getComentario() { return comentario; }
    public void setComentario(String comentario) { this.comentario = comentario; }
    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }
}
