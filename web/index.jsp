<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de Curso Virtual</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>

    <div class="container">
        <h2>Registro de Estudiantes</h2>

        <form action="RegistroServlet" method="post">

            <label>Nombre del estudiante</label>
            <input type="text" name="nombre" required>

            <label>Correo electrónico</label>
            <input type="email" name="correo" required>

            <label>Curso seleccionado</label>
            <select name="curso" required>
                <option value="">Seleccione un curso</option>
                <option value="Programación Web">Programación Web</option>
                <option value="Bases de Datos">Bases de Datos</option>
                <option value="Redes">Redes</option>
            </select>

            <div class="botones">
                <button type="submit" name="accion" value="guardar">
                    Guardar
                </button>

                <button type="submit" name="accion" value="mostrar">
                    Mostrar
                </button>
            </div>

        </form>
    </div>

</body>
</html>
