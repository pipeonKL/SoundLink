package com.soundlink.entidades;

import java.io.Serializable;
import java.util.List;

public class Calendario implements Serializable {
    private int idMusico;
    private String mesActual;
    private List<Integer> diasDisponibles;
    private List<Integer> diasOcupados;

    public Calendario() {}

    public Calendario(int idMusico, String mesActual, List<Integer> diasDisponibles, List<Integer> diasOcupados) {
        this.idMusico = idMusico;
        this.mesActual = mesActual;
        this.diasDisponibles = diasDisponibles;
        this.diasOcupados = diasOcupados;
    }

    public int getIdMusico() { return idMusico; }
    public void setIdMusico(int idMusico) { this.idMusico = idMusico; }
    public String getMesActual() { return mesActual; }
    public void setMesActual(String mesActual) { this.mesActual = mesActual; }
    public List<Integer> getDiasDisponibles() { return diasDisponibles; }
    public void setDiasDisponibles(List<Integer> diasDisponibles) { this.diasDisponibles = diasDisponibles; }
    public List<Integer> getDiasOcupados() { return diasOcupados; }
    public void setDiasOcupados(List<Integer> diasOcupados) { this.diasOcupados = diasOcupados; }
}
