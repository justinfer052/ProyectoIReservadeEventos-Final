<%-- 
Document   : my-reservations
Created on : 20 feb 2026, 11:34:20 a. m.
Author     : justi
--%>

<%@page import="java.util.List"%>
<%@page import="model.pckg.myapp.Reservation"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Mis reservas</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            List<Reservation> reserveList = (List<Reservation>) request.getAttribute("reserveList");
        %>

        <div class="container mt-5">
            <h2 class="text-center mb-4">Mis reservas</h2>

            <% if (reserveList == null || reserveList.isEmpty()) { %>
                <div class="alert alert-info text-center">
                    No tienes reservas registradas.
                </div>
            <% } else { %>

            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Evento</th>
                        <th>Fecha evento</th>
                        <th>Cantidad</th>
                        <th>Código</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Reservation reservation : reserveList) { 
                        String nombreEventoJs = reservation.getNombreEvento() == null 
                                ? "" 
                                : reservation.getNombreEvento().replace("\\", "\\\\").replace("'", "\\'");
                    %>
                    <tr>
                        <td><%= reservation.getNombreEvento() %></td>
                        <td><%= reservation.getFechaEvento() %></td>
                        <td><%= reservation.getCantidad() %></td>
                        <td><%= reservation.getCodigoConfirmacion() %></td>
                        <td>
                            <div class="d-flex gap-2 flex-wrap align-items-center">
                                <!-- Botón Cancelar -->
                                <button type="button"
                                        class="btn btn-danger btn-sm"
                                        data-bs-toggle="modal"
                                        data-bs-target="#cancelModal"
                                        onclick="setCancelData(<%= reservation.getId() %>, '<%= nombreEventoJs %>')">
                                    Cancelar
                                </button>

                                <!-- Cantidad para modificar -->
                                <input type="number"
                                       id="qty_<%= reservation.getId() %>"
                                       min="1"
                                       value="<%= reservation.getCantidad() %>"
                                       class="form-control form-control-sm"
                                       style="width:90px;">

                                <!-- Botón Modificar -->
                                <button type="button"
                                        class="btn btn-primary btn-sm"
                                        data-bs-toggle="modal"
                                        data-bs-target="#updateModal"
                                        onclick="setUpdateData(<%= reservation.getId() %>, '<%= nombreEventoJs %>', document.getElementById('qty_<%= reservation.getId() %>').value)">
                                    Modificar
                                </button>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <% } %>
        </div>

        <!-- Modal Cancelar -->
        <div class="modal fade" id="cancelModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">Confirmar cancelación</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="cancelMessage">
                        ¿Está seguro de que desea cancelar esta reserva?
                    </div>
                    <div class="modal-footer">
                        <form method="POST" action="ReservationsServlet" class="d-inline">
                            <input type="hidden" name="action" value="Cancel"/>
                            <input type="hidden" name="reservaId" id="cancelReservaId"/>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                            <button type="submit" class="btn btn-danger">Sí, cancelar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Modificar -->
        <div class="modal fade" id="updateModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title">Confirmar actualización</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="updateMessage">
                        ¿Está seguro de que desea actualizar esta reserva?
                    </div>
                    <div class="modal-footer">
                        <form method="POST" action="ReservationsServlet" class="d-inline">
                            <input type="hidden" name="action" value="UpdateQty"/>
                            <input type="hidden" name="reservaId" id="updateReservaId"/>
                            <input type="hidden" name="newQty" id="updateNewQty"/>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                            <button type="submit" class="btn btn-primary">Sí, actualizar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function setCancelData(reservaId, nombreEvento) {
                document.getElementById("cancelReservaId").value = reservaId;
                document.getElementById("cancelMessage").innerHTML =
                        "¿Está seguro de que desea cancelar la reserva del evento <strong>" + nombreEvento + "</strong>?";
            }

            function setUpdateData(reservaId, nombreEvento, newQty) {
                if (!newQty || parseInt(newQty) < 1) {
                    alert("La cantidad debe ser mayor o igual a 1.");
                    return;
                }

                document.getElementById("updateReservaId").value = reservaId;
                document.getElementById("updateNewQty").value = newQty;
                document.getElementById("updateMessage").innerHTML =
                        "¿Está seguro de que desea actualizar la reserva del evento <strong>" + nombreEvento +
                        "</strong> a <strong>" + newQty + "</strong> entrada(s)?";
            }
        </script>
    </body>
</html>