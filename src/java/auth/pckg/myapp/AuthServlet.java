/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package auth.pckg.myapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.pckg.myapp.User;
import users.pckg.myapp.UsersDAO;

/**
 *
 * @author justi
 */
public class AuthServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null || action.equals("Login")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (action.equals("Register")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (action.equals("Logout")) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("AuthServlet?action=Login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        UsersDAO dao = new UsersDAO();

        if ("Register".equals(action)) {
            String nombre = request.getParameter("txtNombre");
            String correo = request.getParameter("txtCorreo");
            String pass1 = request.getParameter("txtPass1");
            String pass2 = request.getParameter("txtPass2");

            if (nombre == null || correo == null || pass1 == null || pass2 == null
                    || nombre.isBlank() || correo.isBlank() || pass1.isBlank()) {
                request.setAttribute("error", "Complete todos los campos.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            if (!pass1.equals(pass2)) {
                request.setAttribute("error", "Las contraseñas no coinciden.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            if (dao.emailExists(correo)) {
                request.setAttribute("error", "Ese correo ya existe.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            User u = new User();
            u.setNombre(nombre);
            u.setCorreo(correo);
            u.setContrasena(pass1);
            u.setRol("USER");

            dao.insertUser(u);
            response.sendRedirect("AuthServlet?action=Login");
            return;
        }

        if ("Login".equals(action)) {
            String correo = request.getParameter("txtCorreo");
            String pass = request.getParameter("txtPass");

            User u = dao.login(correo, pass);
            if (u == null) {
                request.setAttribute("error", "Credenciales incorrectas.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession(true);
            session.setAttribute("user", u);

            // aqui se redirecciona según el rol, admin o usuario normal
            if ("ADMIN".equals(u.getRol())) {
                response.sendRedirect("AdminEventsServlet");
            } else {
                response.sendRedirect("EventsServlet");
            }
        }
    }

}
