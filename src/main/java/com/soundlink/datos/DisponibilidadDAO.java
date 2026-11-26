package com.soundlink.datos;

import com.soundlink.entidades.Calendario;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

public class DisponibilidadDAO {
    private static final Map<Integer, Calendario> CALENDARIOS = new HashMap<>();

    static {
        for (int i = 1; i <= 8; i++) {
            CALENDARIOS.put(i, new Calendario(
                i,
                "Diciembre 2026",
                Arrays.asList(4, 5, 11, 12, 18, 19, 26, 27),
                Arrays.asList(6, 13, 20, 24, 31)
            ));
        }
    }

    public Calendario consultar(int idMusico) {
        return CALENDARIOS.getOrDefault(idMusico,
            new Calendario(idMusico, "Diciembre 2026", Arrays.asList(5, 12, 19), Arrays.asList(6, 13)));
    }
}
