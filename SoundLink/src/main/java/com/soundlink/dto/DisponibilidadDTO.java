package com.soundlink.dto;

import java.io.Serializable;
import java.util.List;

public class DisponibilidadDTO implements Serializable {
    private int idMusico;
    private String mes;
    private List<Integer> fechasLibres;

    public DisponibilidadDTO(int idMusico, String mes, List<Integer> fechasLibres) {
        this.idMusico = idMusico;
        this.mes = mes;
        this.fechasLibres = fechasLibres;
    }

    public int getIdMusico() { return idMusico; }
    public String getMes() { return mes; }
    public List<Integer> getFechasLibres() { return fechasLibres; }
}
