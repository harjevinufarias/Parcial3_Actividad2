<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Estudiante"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Estudiantes</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>

    <div class="container table-container">
        <h2>Estudiantes Registrados</h2>

        <table>
            <tr>
                <th>Nombre</th>
                <th>Correo</th>
                <th>Curso</th>
            </tr>

            <%
                List<Estudiante> lista =
                    (List<Estudiante>) request.getAttribute("listaEstudiantes");

                if (lista != null && !lista.isEmpty()) {
                    for (Estudiante e : lista) {
            %>
            <tr>
                <td><%= e.getNombre() %></td>
                <td><%= e.getCorreo() %></td>
                <td><%= e.getCurso() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="3">No hay estudiantes registrados</td>
            </tr>
            <%
                }
            %>

        </table>

        <a href="index.jsp">Volver al formulario</a>
    </div>

</body>
</html>
