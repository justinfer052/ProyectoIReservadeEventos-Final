<%-- 
    Document   : admin-events
    Created on : 20 feb 2026, 11:33:15 a. m.
    Author     : justi
--%>

<%@page import="java.util.List"%>
<%@page import="model.pckg.myapp.Event"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Admin Eventos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            List<Event> eventList = (List<Event>) request.getAttribute("eventList");
        %>

        <div class="container" style="margin-top:3rem;">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3>Administración de eventos</h3>
                <a class="btn btn-primary" href="AdminEventsServlet?action=New">Crear evento</a>
            </div>

            <div class="row">
                <%
                    if (eventList != null && !eventList.isEmpty()) {
                        for (Event e : eventList) {
                %>
                <div class="col-md-4 mb-3">
                    <div class="card h-100 shadow-sm">
                        <img class="card-img-top"
                             style="height:180px; object-fit:cover;"
                             src="<%= (e.getFoto() == null || e.getFoto().isBlank()) ? "https://via.placeholder.com/600x300" : e.getFoto()%>"
                             alt="Imagen del evento">

                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title"><%= e.getNombre()%></h5>
                            <p class="card-text">
                                <b>Fecha:</b> <%= e.getFecha()%><br>
                                <b>Disp:</b> <%= e.getEntradasDisponibles()%> / <%= e.getEntradasTotales()%>
                            </p>

                            <div class="mt-auto">
                                <a class="btn btn-primary btn-sm"
                                   href="AdminEventsServlet?action=Edit&eventId=<%= e.getId()%>">
                                    Editar
                                </a>

                                <button class="btn btn-danger btn-sm"
                                        data-bs-toggle="modal"
                                        data-bs-target="#deleteModal"
                                        onclick="setDeleteId(<%= e.getId()%>, '<%= e.getNombre().replace("'", "\\'")%>')">
                                    Eliminar
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="col-12">
                    <div class="alert alert-warning text-center">
                        No hay eventos registrados.
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        </div>

        <!-- Modal de confirmación para eliminar -->
        <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">Confirmar eliminación</h5>
                        <button type="button"
                                class="btn-close btn-close-white"
                                data-bs-dismiss="modal"
                                aria-label="Cerrar">
                        </button>
                    </div>
                    <div class="modal-body" id="deleteMessage">
                        ¿Está seguro que desea eliminar este evento?
                    </div>
                    <div class="modal-footer">
                        <button type="button"
                                class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancelar
                        </button>
                        <a id="confirmDeleteBtn" class="btn btn-danger">
                            Sí, eliminar
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function setDeleteId(id, nombre) {
                document.getElementById("confirmDeleteBtn").href =
                        "AdminEventsServlet?action=Delete&eventId=" + id;

                document.getElementById("deleteMessage").innerHTML =
                        "¿Está seguro que desea eliminar el evento <strong>" + nombre + "</strong>?";
            }
        </script>
    </body>
</html>