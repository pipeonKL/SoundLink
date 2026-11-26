package com.soundlink.negocio;

import com.soundlink.datos.MusicoDAO;
import com.soundlink.entidades.Musico;
import com.soundlink.entidades.Venue;
import java.util.List;

public class MusicoService {
    private final MusicoDAO musicoDAO = new MusicoDAO();

    public List<Musico> obtenerTodosMusicos() {
        return musicoDAO.listarTodos();
    }

    public List<Venue> obtenerTodosVenues() {
        return musicoDAO.listarVenues();
    }

    public List<Musico> filtrarPorCiudad(String ciudad) {
        return musicoDAO.filtrarPorCiudad(ciudad);
    }

    public List<Musico> filtrarPorGenero(String genero) {
        return musicoDAO.filtrarPorGenero(genero);
    }
}
