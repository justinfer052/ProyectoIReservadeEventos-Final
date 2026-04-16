<%@ page import="java.util.List" %>
<%@ page import="model.pckg.myapp.Reservation" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Mantenimiento de Reservas</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            List<Reservation> reserveList = (List<Reservation>) request.getAttribute("reserveList");
        %>

        <div class="container mt-5">
            <h2 class="text-center mb-4">Lista de Reservas</h2>

            <% if (reserveList == null || reserveList.isEmpty()) { %>
            <div class="alert alert-info text-center">
                No hay reservas registradas.
            </div>
            <% } else { %>

            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Evento</th>
                        <th>Fecha evento</th>
                        <th>Correo usuario</th>
                        <th>Cantidad</th>
                        <th>Código</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Reservation reservation : reserveList) {%>
                    <tr>
                        <td><%= reservation.getNombreEvento()%></td>
                        <td><%= reservation.getFechaEvento()%></td>
                        <td><%= reservation.getCorreoUsuario()%></td>
                        <td><%= reservation.getCantidad()%></td>
                        <td><%= reservation.getCodigoConfirmacion()%></td>
                        <td>
                            <button class="btn btn-danger btn-sm"
                                    data-bs-toggle="modal"
                                    data-bs-target="#deleteModal"
                                    onclick="setDeleteId(<%= reservation.getId()%>, '<%= reservation.getCorreoUsuario() == null ? "" : reservation.getCorreoUsuario().replace("'", "\\'")%>')">
                                Eliminar
                            </button>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% }%>
        </div>

        <!-- Modal -->
        <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">Confirmar eliminación</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="deleteMessage">
                        ¿Está seguro de que quiere eliminar esta reserva?
                    </div>
                    <div class="modal-footer">
                        <form id="deleteForm" method="POST" action="ReservationsServlet" class="d-inline">
                            <input type="hidden" name="action" value="Delete">
                            <input type="hidden" name="reservaId" id="reservaIdInput">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-danger">Sí, eliminar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function setDeleteId(reservaId, correoUsuario) {
                document.getElementById("reservaIdInput").value = reservaId;

                if (correoUsuario && correoUsuario.trim() !== "") {
                    document.getElementById("deleteMessage").innerHTML =
                            "¿Está seguro de que quiere eliminar esta reserva hecha por el usuario <strong>" + correoUsuario + "</strong>?";
                } else {
                    document.getElementById("deleteMessage").innerHTML =
                            "¿Está seguro de que quiere eliminar esta reserva?";
                }
            }
        </script>
    </body>
</html>