/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package filters.pckg.myapp;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.pckg.myapp.User;

public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("AuthServlet?action=Login");
            return;
        }

        User u = (User) session.getAttribute("user");
        if (u == null || !"ADMIN".equals(u.getRol())) {
            response.sendRedirect("EventsServlet"); // o una página “403”
            return;
        }
        chain.doFilter(req, res);
    }
}
