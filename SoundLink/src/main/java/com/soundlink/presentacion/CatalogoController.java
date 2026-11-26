package com.soundlink.presentacion;

import com.soundlink.datos.SolicitudDAO;
import com.soundlink.datos.UsuarioDAO;
import com.soundlink.db.ConexionBD;
import com.soundlink.entidades.Calendario;
import com.soundlink.entidades.Musico;
import com.soundlink.entidades.Resena;
import com.soundlink.entidades.Servicio;
import com.soundlink.entidades.Solicitud;
import com.soundlink.entidades.Usuario;
import com.soundlink.entidades.Venue;
import com.soundlink.negocio.AgrupacionService;
import com.soundlink.negocio.DisponibilidadService;
import com.soundlink.negocio.MusicoService;
import com.soundlink.negocio.ServicioMusicalService;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/catalogo", "/auth", "/cotizar"}, loadOnStartup = 1)
public class CatalogoController extends HttpServlet {

    private final MusicoService musicoService = new MusicoService();
    private final AgrupacionService agrupacionService = new AgrupacionService();
    private final ServicioMusicalService servicioMusicalService = new ServicioMusicalService();
    private final DisponibilidadService disponibilidadService = new DisponibilidadService();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final SolicitudDAO solicitudDAO = new SolicitudDAO();

    @Override
    public void init() throws ServletException {
        ServletContext ctx = getServletContext();
        boolean pgActivo = ConexionBD.isPostgreSQLDisponible();
        System.out.println("====================================================");
        System.out.println("[SoundLink] Estado PostgreSQL: " + (pgActivo ? "CONECTADO (soundlink_db)" : "MODO RESPALDO EN MEMORIA"));
        System.out.println("====================================================");

        List<Musico> musicos = musicoService.obtenerTodosMusicos();
        List<Venue> venues = musicoService.obtenerTodosVenues();

        Map<Integer, List<Servicio>> serviciosMap = new HashMap<>();
        Map<Integer, List<Resena>> resenasMap = new HashMap<>();
        Map<Integer, Calendario> calendarioMap = new HashMap<>();

        for (Musico m : musicos) {
            serviciosMap.put(m.getIdMusico(), servicioMusicalService.obtenerServiciosMusico(m.getIdMusico()));
            resenasMap.put(m.getIdMusico(), servicioMusicalService.obtenerResenasMusico(m.getIdMusico()));
            calendarioMap.put(m.getIdMusico(), disponibilidadService.consultarDisponibilidad(m.getIdMusico()));
        }

        ctx.setAttribute("pgActivo", pgActivo);
        ctx.setAttribute("musicosList", musicos);
        ctx.setAttribute("venuesList", venues);
        ctx.setAttribute("agrupacionesList", agrupacionService.listarAgrupaciones());
        ctx.setAttribute("serviciosMap", serviciosMap);
        ctx.setAttribute("resenasMap", resenasMap);
        ctx.setAttribute("calendarioMap", calendarioMap);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session != null) session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/index.jsp?msg=logout");
            return;
        }
        String vista = req.getParameter("vista");
        if ("venues".equals(vista)) {
            req.getRequestDispatcher("/venues.jsp").forward(req, resp);
        } else if ("artistas".equals(vista)) {
            req.getRequestDispatcher("/artistas.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        HttpSession session = req.getSession(true);

        if ("login".equals(action)) {
            String correo = req.getParameter("correo");
            String contrasena = req.getParameter("contrasena");
            Usuario u = usuarioDAO.autenticar(correo, contrasena);
            if (u == null) {
                resp.sendRedirect(req.getContextPath() + "/login.jsp?error=credenciales");
                return;
            }
            session.setAttribute("usuarioSesion", u);
            session.setAttribute("misSolicitudes", solicitudDAO.listarPorUsuario(u.getIdUsuario()));
            resp.sendRedirect(req.getContextPath() + "/index.jsp?msg=login_ok");
            return;
        }

        if ("register".equals(action)) {
            String nombre = req.getParameter("nombre");
            String correo = req.getParameter("correo");
            String contrasena = req.getParameter("contrasena");
            String rol = req.getParameter("rol");
            if (rol == null || rol.isEmpty()) rol = "Cliente / Venue";

            Usuario nuevo = new Usuario(0, nombre, correo, contrasena, rol);
            Usuario guardado = usuarioDAO.registrar(nuevo);
            session.setAttribute("usuarioSesion", guardado);
            resp.sendRedirect(req.getContextPath() + "/index.jsp?msg=register_ok");
            return;
        }

        if ("cotizar".equals(action)) {
            String destino = req.getParameter("destino");
            String fecha = req.getParameter("fecha");
            String ofertaStr = req.getParameter("oferta");
            String mensaje = req.getParameter("mensaje");
            String idMusicoStr = req.getParameter("idMusico");

            int idMusico = 0;
            try {
                if (idMusicoStr != null && !idMusicoStr.isEmpty()) idMusico = Integer.parseInt(idMusicoStr);
            } catch (Exception ignored) {}

            double oferta = 0;
            try {
                if (ofertaStr != null && !ofertaStr.isEmpty()) {
                    oferta = Double.parseDouble(ofertaStr.replaceAll("[^0-9.]", ""));
                }
            } catch (Exception ignored) {}

            Usuario u = (Usuario) session.getAttribute("usuarioSesion");
            int idUsuario = (u != null) ? u.getIdUsuario() : 0;

            Solicitud sol = new Solicitud(0, idUsuario, idMusico, destino, fecha, oferta, mensaje, "Pendiente");
            sol = solicitudDAO.guardar(sol);

            @SuppressWarnings("unchecked")
            List<Solicitud> solicitudes = (List<Solicitud>) session.getAttribute("misSolicitudes");
            if (solicitudes == null) solicitudes = new ArrayList<>();
            solicitudes.add(sol);
            session.setAttribute("misSolicitudes", solicitudes);

            String origin = req.getParameter("origin");
            if ("venues".equals(origin)) {
                resp.sendRedirect(req.getContextPath() + "/venues.jsp?msg=solicitud_ok");
            } else {
                resp.sendRedirect(req.getContextPath() + "/artistas.jsp?msg=cotizacion_ok");
            }
        }
    }
}
