package interfaces;

import java.util.List;

import entidades.Alumno;
import entidades.Matricula;

public interface AlumnoInterface {

	Alumno login(String codigo, String clave);

	int registrarAcceso(int idAlumno);

	List<Matricula> listarCursos(int idAlumno);

}
