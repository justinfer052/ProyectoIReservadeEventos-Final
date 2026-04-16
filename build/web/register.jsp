<%-- 
    Document   : register
    Created on : 20 feb 2026, 11:29:55 a. m.
    Author     : justi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <title>Registro</title>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <div class="container" style="margin-top:4rem; max-width:520px;">
            <h3>Registro</h3>

            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) {%>
            <div class="alert alert-danger"><%=error%></div>
            <% }%>

            <form method="POST" action="AuthServlet" onsubmit="return validateForm()">
                <input type="hidden" name="action" value="Register"/>

                <div class="form-floating mb-3">
                    <input class="form-control" name="txtNombre" id="txtNombre" placeholder="Nombre">
                    <label for="txtNombre">Nombre</label>
                </div>

                <div class="form-floating mb-3">
                    <input class="form-control" type="email" name="txtCorreo" id="txtCorreo" placeholder="Correo">
                    <label for="txtCorreo">Correo</label>
                </div>

                <div class="form-floating mb-3">
                    <input class="form-control" type="password" name="txtPass1" id="txtPass1" placeholder="Contraseña">
                    <label for="txtPass1">Contraseña</label>
                </div>

                <div class="form-floating mb-3">
                    <input class="form-control" type="password" name="txtPass2" id="txtPass2" placeholder="Repetir">
                    <label for="txtPass2">Repetir contraseña</label>
                </div>

                <button class="btn btn-primary w-100">Crear cuenta</button>
                <a class="btn btn-link w-100" href="AuthServlet?action=Login">Ya tengo cuenta</a>
            </form>
        </div>

        <script>
            function validateForm() {
                const p1 = document.getElementById("txtPass1").value;
                const p2 = document.getElementById("txtPass2").value;
                if (p1 !== p2) {
                    alert("Las contraseñas no coinciden");
                    return false;
                }
                return true;
            }
        </script>
    </body>
</html>