package interfaces;

import entidades.Boleta;
import entidades.Curso;
import entidades.Matricula;

import java.util.List;

public interface MatriculaInterface {
    List<Curso> listarDisponibles(int idAlumno, String periodo);

    int matricular(int idAlumno, String periodo, List<Integer> cursos);

    List<Matricula> listarMatriculas(int idAlumno, String periodo);

    boolean anular(int idAlumno,int idMatricula);

    Boleta obtenerBoleta(int idAlumno, int idBoleta);

    // Notas del docente
    List<Matricula> listarAlumnos(int idCurso, String periodo);

    boolean guardarNotas(int idCurso, List<Matricula> notas);
}
