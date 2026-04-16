package reservations.pckg.myapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.pckg.myapp.User;

public class ReservationsServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);
        User u = (User) session.getAttribute("user");

        ReservationsDAO dao = new ReservationsDAO();  // Asegúrate de que la clase sea la correcta

        if ("Create".equals(action)) {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            int qty = Integer.parseInt(request.getParameter("qty"));

            String code = dao.createReservation(u.getId(), eventId, qty);
            if (code == null) {
                request.setAttribute("error", "No hay cupo suficiente o ocurrió un error.");
                response.sendRedirect("EventsServlet?action=Detail&eventId=" + eventId);
                return;
            }

            response.sendRedirect("ProfileServlet");
            return;
        }

        if ("Cancel".equals(action)) {
            int reservaId = Integer.parseInt(request.getParameter("reservaId"));
            dao.cancelReservation(reservaId, u.getId()); // Aquí cancelamos la reserva
            response.sendRedirect("ProfileServlet");
            return;
        }

        if ("UpdateQty".equals(action)) {
            int reservaId = Integer.parseInt(request.getParameter("reservaId"));
            int newQty = Integer.parseInt(request.getParameter("newQty"));
            boolean updated = dao.updateReservationQty(reservaId, u.getId(), newQty); // Actualizar la cantidad
            if (!updated) {
                request.setAttribute("error", "Error al actualizar la cantidad.");
                response.sendRedirect("ProfileServlet");
            } else {
                response.sendRedirect("ProfileServlet");
            }
        }

        if ("Delete".equals(action)) {
            int reservaId = Integer.parseInt(request.getParameter("reservaId"));
            dao.deleteReservation(reservaId); // Eliminar la reserva
            response.sendRedirect("ProfileServlet");
        }
    }
}