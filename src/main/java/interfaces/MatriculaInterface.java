package interfaces;

import entidades.Curso;
import entidades.Matricula;

import java.util.List;

public interface MatriculaInterface {
    List<Curso> listarDisponibles(int idAlumno, String periodo);

    int matricular(int idAlumno, String periodo, List<Integer> cursos);

    List<Matricula> listarMatriculas(int idAlumno, String periodo);

    boolean anular(int idAlumno,int idMatricula);

}
