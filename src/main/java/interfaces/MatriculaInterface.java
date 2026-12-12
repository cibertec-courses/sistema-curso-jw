package interfaces;

import entidades.Curso;

import java.util.List;

public interface MatriculaInterface {
    List<Curso> listarDisponibles(int idAlumno, String periodo);

    int matricular(int idAlumno, String periodo, List<Integer> cursos);
}
