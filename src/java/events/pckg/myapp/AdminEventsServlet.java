/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package events.pckg.myapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;
import model.pckg.myapp.Event;

public class AdminEventsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        EventsDAO dao = new EventsDAO();

        if (action == null) {
            List<Event> list = dao.getAllEvents();
            request.setAttribute("eventList", list);
            request.getRequestDispatcher("admin-events.jsp").forward(request, response);
            return;
        }

        if (action.equals("New")) {
            request.getRequestDispatcher("event-form.jsp").forward(request, response);
            return;
        }

        if (action.equals("Edit")) {
            int id = Integer.parseInt(request.getParameter("eventId"));
            Event e = dao.getEventById(id);
            request.setAttribute("event", e);
            request.getRequestDispatcher("event-form.jsp").forward(request, response);
            return;
        }

        if (action.equals("Delete")) {
            int id = Integer.parseInt(request.getParameter("eventId"));
            dao.deleteEvent(id);
            response.sendRedirect("AdminEventsServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("txtEventId");
        String nombre = request.getParameter("txtNombre");
        String descripcion = request.getParameter("txtDescripcion");
        String fechaStr = request.getParameter("txtFecha"); // "YYYY-MM-DDTHH:MM"
        String foto = request.getParameter("txtFoto");
        String ubicacion = request.getParameter("txtUbicacion");
        String totalesStr = request.getParameter("txtTotales");
        String disponiblesStr = request.getParameter("txtDisponibles");
        String precioStr = request.getParameter("txtPrecio");

        Event e = new Event();
        e.setNombre(nombre);
        e.setDescripcion(descripcion);
        e.setFoto(foto);
        e.setUbicacion(ubicacion);

        Timestamp ts = Timestamp.valueOf(fechaStr.replace("T", " ") + ":00");
        e.setFecha(ts);

        e.setEntradasTotales(Integer.parseInt(totalesStr));
        e.setEntradasDisponibles(Integer.parseInt(disponiblesStr));
        e.setPrecio(new BigDecimal(precioStr));

        EventsDAO dao = new EventsDAO();

        if (idStr == null || idStr.equals("")) {
            // al crear, normalmente disponibles = totales
            e.setEntradasDisponibles(e.getEntradasTotales());
            dao.insertEvent(e);
        } else {
            e.setId(Integer.parseInt(idStr));
            dao.updateEvent(e);
        }

        response.sendRedirect("AdminEventsServlet");
    }
}
