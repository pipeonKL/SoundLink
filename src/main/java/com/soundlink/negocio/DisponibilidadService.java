package com.soundlink.negocio;

import com.soundlink.datos.DisponibilidadDAO;
import com.soundlink.entidades.Calendario;

public class DisponibilidadService {
    private final DisponibilidadDAO disponibilidadDAO = new DisponibilidadDAO();

    public Calendario consultarDisponibilidad(int idMusico) {
        return disponibilidadDAO.consultar(idMusico);
    }
}
