/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package events.pckg.myapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import model.pckg.myapp.Event;

public class EventsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        EventsDAO dao = new EventsDAO();

        if (action == null) {
            List<Event> list = dao.getAllEvents();
            request.setAttribute("eventList", list);
            request.getRequestDispatcher("events.jsp").forward(request, response);
            return;
        }

        if (action.equals("Detail")) {
            int id = Integer.parseInt(request.getParameter("eventId"));
            Event e = dao.getEventById(id);
            request.setAttribute("event", e);
            request.getRequestDispatcher("event-detail.jsp").forward(request, response);
        }
    }
}
