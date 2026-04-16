<%-- 
    Document   : login
    Created on : 20 feb 2026, 11:30:34 a. m.
    Author     : justi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <title>Login</title>
    </head>
    <body>
        <jsp:include page="navbar.jsp" />

        <div class="container" style="margin-top:4rem; max-width:520px;">
            <h3>Iniciar sesión</h3>

            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) {%>
            <div class="alert alert-danger"><%=error%></div>
            <% }%>

            <form method="POST" action="AuthServlet">
                <input type="hidden" name="action" value="Login"/>

                <div class="form-floating mb-3">
                    <input class="form-control" type="email" name="txtCorreo" id="txtCorreo" placeholder="Correo">
                    <label for="txtCorreo">Correo</label>
                </div>

                <div class="form-floating mb-3">
                    <input class="form-control" type="password" name="txtPass" id="txtPass" placeholder="Contraseña">
                    <label for="txtPass">Contraseña</label>
                </div>

                <button class="btn btn-primary w-100">Entrar</button>
                <a class="btn btn-link w-100" href="AuthServlet?action=Register">Crear cuenta</a>
            </form>
        </div>
    </body>
</html>