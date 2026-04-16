<%-- 
    Document   : events
    Created on : 20 feb 2026, 11:31:14 a. m.
    Author     : justi
--%>

<%@page import="java.util.List"%>
<%@page import="model.pckg.myapp.Event"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <title>Eventos</title>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            List<Event> eventList = (List<Event>) request.getAttribute("eventList");
        %>

        <div class="container" style="margin-top:3rem;">
            <h3>Eventos disponibles</h3>

            <div class="row">
                <% for (Event e : eventList) {%>
                <div class="col-md-4" style="margin-top:10px;">
                    <div class="card h-100">
                        <img class="card-img-top" style="height:180px; object-fit:cover;"
                             src="<%= (e.getFoto() == null || e.getFoto().isBlank()) ? "https://via.placeholder.com/600x300" : e.getFoto()%>">

                        <div class="card-body">
                            <h5 class="card-title"><%=e.getNombre()%></h5>
                            <p class="card-text">
                                <b>Fecha:</b> <%=e.getFecha()%><br>
                                <b>Ubicación:</b> <%=e.getUbicacion()%><br>
                                <b>Disponibles:</b> <%=e.getEntradasDisponibles()%><br>
                                <b>Precio:</b> ₡ <%=e.getPrecio()%>
                            </p>

                            <a class="btn btn-primary"
                               href="EventsServlet?action=Detail&eventId=<%=e.getId()%>">Ver detalle</a>
                        </div>
                    </div>
                </div>
                <% }%>
            </div>
        </div>
    </body>
</html>