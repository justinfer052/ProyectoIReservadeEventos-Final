<%-- 
    Document   : event-form
    Created on : 20 feb 2026, 11:33:45 a. m.
    Author     : justi
--%>

<%@page import="model.pckg.myapp.Event"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <title>Evento Form</title>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <%
            Event e = (Event) request.getAttribute("event");
            String titulo = (e == null) ? "Crear evento" : "Modificar evento";
            boolean esEdicion = (e != null);
        %>

        <div class="container" style="margin-top:3rem; max-width:720px;">
            <div class="card">
                <div class="card-header"><h3><%= titulo%></h3></div>
                <div class="card-body">

                    <form id="eventForm" method="POST" action="AdminEventsServlet">
                        <input type="hidden" name="txtEventId" id="txtEventId" value="<%= (e == null) ? "" : e.getId()%>"/>

                        <div class="form-floating mb-3">
                            <input class="form-control" name="txtNombre" id="txtNombre" placeholder="Nombre"
                                   value="<%= (e == null) ? "" : e.getNombre()%>">
                            <label for="txtNombre">Nombre</label>
                        </div>

                        <div class="form-floating mb-3">
                            <textarea class="form-control" name="txtDescripcion" id="txtDescripcion" style="height:120px"
                                      placeholder="Descripción"><%= (e == null) ? "" : e.getDescripcion()%></textarea>
                            <label for="txtDescripcion">Descripción</label>
                        </div>

                        <div class="form-floating mb-3">
                            <input class="form-control" type="datetime-local" name="txtFecha" id="txtFecha"
                                   value="<%= (e == null || e.getFecha() == null) ? "" : e.getFecha().toString().replace(" ", "T").substring(0, 16)%>">
                            <label for="txtFecha">Fecha y hora</label>
                        </div>

                        <div class="form-floating mb-3">
                            <input class="form-control" name="txtFoto" id="txtFoto" placeholder="URL Foto"
                                   value="<%= (e == null) ? "" : e.getFoto()%>">
                            <label for="txtFoto">Foto (URL)</label>
                        </div>

                        <div class="form-floating mb-3">
                            <input class="form-control" name="txtUbicacion" id="txtUbicacion" placeholder="Ubicación"
                                   value="<%= (e == null) ? "" : e.getUbicacion()%>">
                            <label for="txtUbicacion">Ubicación</label>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-floating mb-3">
                                    <input class="form-control" type="number" name="txtTotales" id="txtTotales" placeholder="Totales"
                                           value="<%= (e == null) ? "0" : e.getEntradasTotales()%>">
                                    <label for="txtTotales">Entradas totales</label>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-floating mb-3">
                                    <input class="form-control" type="number" name="txtDisponibles" id="txtDisponibles" placeholder="Disponibles"
                                           value="<%= (e == null) ? "0" : e.getEntradasDisponibles()%>">
                                    <label for="txtDisponibles">Entradas disponibles</label>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="form-floating mb-3">
                                    <input class="form-control" type="number" step="0.01" name="txtPrecio" id="txtPrecio" placeholder="Precio"
                                           value="<%= (e == null || e.getPrecio() == null) ? "0.00" : e.getPrecio()%>">
                                    <label for="txtPrecio">Precio</label>
                                </div>
                            </div>
                        </div>

                        <button class="btn btn-success" type="button" data-bs-toggle="modal" data-bs-target="#confirmModal" onclick="prepararConfirmacion()">
                            <%= esEdicion ? "Actualizar" : "Guardar"%>
                        </button>
                        <a class="btn btn-secondary" href="AdminEventsServlet">Volver</a>
                    </form>
                </div>
            </div>
        </div>

        <!-- Modal de confirmación -->
        <div class="modal fade" id="confirmModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-warning">
                        <h5 class="modal-title">Confirmar acción</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="confirmMessage">
                        ¿Está seguro de que desea realizar esta acción?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="button" class="btn btn-success" onclick="enviarFormulario()">Sí, continuar</button>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function prepararConfirmacion() {
                const txtEventId = document.getElementById("txtEventId").value;
                const mensaje = document.getElementById("confirmMessage");

                if (txtEventId === null || txtEventId === "") {
                    mensaje.innerHTML = "¿Está seguro de que desea guardar este evento?";
                } else {
                    mensaje.innerHTML = "¿Está seguro de que desea actualizar este evento?";
                }
            }

            function enviarFormulario() {
                document.getElementById("eventForm").submit();
            }
        </script>
    </body>
</html>