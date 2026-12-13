package interfaces;

import java.util.List;

import entidades.Alumno;
import entidades.Carrera;
import entidades.Matricula;

public interface AlumnoInterface {

	Alumno login(String codigo, String clave);

	int registrarAcceso(int idAlumno);

	List<Matricula> listarCursos(int idAlumno);

	// Mantenimiento de alumnos
	List<Alumno> listarAlumnos();

	Alumno obtenerAlumno(int idAlumno);

	int registrarAlumno(Alumno alumno);

	int actualizarAlumno(Alumno alumno);

	int cambiarEstado(int idAlumno);

	List<Carrera> listarCarreras();

}
