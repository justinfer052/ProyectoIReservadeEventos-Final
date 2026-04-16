<%-- 
    Document   : navbar
    Created on : 20 feb 2026, 11:28:44?a. m.
    Author     : justi
--%>

<%@page import="model.pckg.myapp.User"%>
<%
    User current = (User) session.getAttribute("user");
    boolean logged = (current != null);
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="EventsServlet"> Ticketing</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="nav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="EventsServlet">Eventos</a></li>

                <% if (logged) { %>
                <li class="nav-item"><a class="nav-link" href="ProfileServlet">Mantenimiento de reservas</a></li>
                    <% if ("ADMIN".equals(current.getRol())) { %>
                <li class="nav-item"><a class="nav-link" href="AdminEventsServlet">Admin eventos</a></li>
                    <% } %>
                    <% } %>
            </ul>

            <ul class="navbar-nav ms-auto">
                <% if (!logged) { %>
                <li class="nav-item"><a class="nav-link" href="AuthServlet?action=Login">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="AuthServlet?action=Register">Registro</a></li>
                    <% } else {%>
                <li class="nav-item">
                    <span class="navbar-text text-white me-3">Hola, <%=current.getNombre()%></span>
                </li>
                <li class="nav-item"><a class="nav-link text-danger" href="AuthServlet?action=Logout">Salir</a></li>
                    <% }%>
            </ul>
        </div>
    </div>
</nav>