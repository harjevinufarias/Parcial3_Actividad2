package datos;

import java.util.ArrayList;
import java.util.List;
import modelo.Estudiante;

public class BaseDatosSimulada {

    // Lista estática (simula la BD)
    private static List<Estudiante> listaEstudiantes = new ArrayList<>();

    // Método para guardar un estudiante
    public static void guardar(Estudiante estudiante) {
        listaEstudiantes.add(estudiante);
    }

    // Método para obtener todos los registros
    public static List<Estudiante> obtenerTodos() {
        return listaEstudiantes;
    }
}
