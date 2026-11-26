package com.soundlink.negocio;

import com.soundlink.datos.ServicioDAO;
import com.soundlink.entidades.Resena;
import com.soundlink.entidades.Servicio;
import java.util.List;

public class ServicioMusicalService {
    private final ServicioDAO servicioDAO = new ServicioDAO();

    public List<Servicio> obtenerServiciosMusico(int idMusico) {
        return servicioDAO.buscarPorMusico(idMusico);
    }

    public List<Resena> obtenerResenasMusico(int idMusico) {
        return servicioDAO.buscarResenasPorMusico(idMusico);
    }
}
