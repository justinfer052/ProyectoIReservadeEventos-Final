<%-- 
    Document   : event-detail
    Created on : 20 feb 2026, 11:32:46 a. m.
    Author     : justi
--%>

<%@page import="model.pckg.myapp.Event"%>
<%@page import="model.pckg.myapp.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <title>Detalle evento</title>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            Event e = (Event) request.getAttribute("event");
            User current = (User) session.getAttribute("user");
            String nombreEventoJs = e.getNombre() == null ? "" : e.getNombre().replace("\\", "\\\\").replace("'", "\\'");
        %>

        <div class="container" style="margin-top:3rem; max-width:900px;">
            <div class="card">
                <img class="card-img-top" style="height:260px; object-fit:cover;"
                     src="<%= (e.getFoto() == null || e.getFoto().isBlank()) ? "https://via.placeholder.com/900x350" : e.getFoto()%>">

                <div class="card-body">
                    <h3><%= e.getNombre()%></h3>
                    <p><%= e.getDescripcion()%></p>

                    <p>
                        <b>Fecha:</b> <%= e.getFecha()%><br>
                        <b>Ubicación:</b> <%= e.getUbicacion()%><br>
                        <b>Disponibles:</b> <%= e.getEntradasDisponibles()%><br>
                        <b>Precio:</b> ₡ <%= e.getPrecio()%>
                    </p>

                    <% if (current != null) {%>
                    <form id="reserveForm" method="POST" action="ReservationsServlet" class="row g-2">
                        <input type="hidden" name="action" value="Create"/>
                        <input type="hidden" name="eventId" value="<%= e.getId()%>"/>

                        <div class="col-md-4">
                            <input type="number"
                                   class="form-control"
                                   id="qty"
                                   name="qty"
                                   min="1"
                                   max="<%= e.getEntradasDisponibles()%>"
                                   value="1">
                        </div>

                        <div class="col-md-4">
                            <button class="btn btn-success w-100" type="button" onclick="prepareReservation()">
                                Reservar
                            </button>
                        </div>
                    </form>
                    <% } else { %>
                    <div class="alert alert-info">
                        Inicia sesión para reservar.
                        <a href="AuthServlet?action=Login">Login</a>
                    </div>
                    <% }%>
                </div>
            </div>
        </div>

        <% if (current != null) { %>
        <!-- Modal de confirmación -->
        <div class="modal fade" id="reserveModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title">Confirmar reservación</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="reserveMessage">
                        ¿Está seguro de que desea reservar esta entrada?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="button" class="btn btn-success" onclick="submitReservation()">Sí, reservar</button>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function prepareReservation() {
                const qtyInput = document.getElementById("qty");
                const qty = parseInt(qtyInput.value);
                const max = <%= e.getEntradasDisponibles()%>;
                const nombreEvento = '<%= nombreEventoJs %>';

                if (isNaN(qty) || qty < 1 || qty > max) {
                    alert("Cantidad inválida. Máximo disponible: " + max);
                    return;
                }

                document.getElementById("reserveMessage").innerHTML =
                        "¿Está seguro de que desea reservar <strong>" + qty +
                        "</strong> entrada(s) para el evento <strong>" + nombreEvento + "</strong>?";

                const modal = new bootstrap.Modal(document.getElementById("reserveModal"));
                modal.show();
            }

            function submitReservation() {
                document.getElementById("reserveForm").submit();
            }
        </script>
        <% } %>
    </body>
</html>