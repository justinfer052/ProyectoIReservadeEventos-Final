package reservations.pckg.myapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import model.pckg.myapp.Reservation;
import model.pckg.myapp.User;

public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User u = (User) session.getAttribute("user");

        ReservationsDAO dao = new ReservationsDAO();
        List<Reservation> reserveList;

        // si el usuario es  admin, muestra todas las reservas
        if ("ADMIN".equals(u.getRol())) {
            reserveList = dao.getAllReservations(); 
            request.setAttribute("reserveList", reserveList);
            request.getRequestDispatcher("admin-reservations.jsp").forward(request, response);
        } else {
            // si es un usuario normal, solo muestra sus reservas
            reserveList = dao.getReservationsByUser(u.getId());
            request.setAttribute("reserveList", reserveList);
            request.getRequestDispatcher("my-reservations.jsp").forward(request, response);
        }
    }
}
