package controlador;

import datos.BaseDatosSimulada;
import modelo.Estudiante;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener la acción del formulario
        String accion = request.getParameter("accion");

        if (accion.equals("guardar")) {

            // Capturar datos del formulario
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String curso = request.getParameter("curso");

            // Crear objeto Estudiante
            Estudiante estudiante = new Estudiante(nombre, correo, curso);

            // Guardar en la "BD"
            BaseDatosSimulada.guardar(estudiante);

            // Redirigir al formulario
            response.sendRedirect("index.jsp");

        } else if (accion.equals("mostrar")) {

            // Obtener lista de estudiantes
            List<Estudiante> lista = BaseDatosSimulada.obtenerTodos();

            // Enviar la lista al JSP
            request.setAttribute("listaEstudiantes", lista);

            // Redirigir a listar.jsp
            request.getRequestDispatcher("listar.jsp").forward(request, response);
        }
    }
}
