package com.soundlink.negocio;

import com.soundlink.datos.AgrupacionDAO;
import com.soundlink.entidades.Agrupacion;
import java.util.List;

public class AgrupacionService {
    private final AgrupacionDAO agrupacionDAO = new AgrupacionDAO();

    public List<Agrupacion> listarAgrupaciones() {
        return agrupacionDAO.listarTodas();
    }
}
