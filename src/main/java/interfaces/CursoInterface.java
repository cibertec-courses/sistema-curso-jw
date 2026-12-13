package interfaces;


import java.util.List;

import entidades.Curso;

public interface CursoInterface {
	int registarCurso(Curso curso);
	
	List<Curso> listarCursos();
	// Catalogo publico: filtra por nombre o codigo y por nivel
	List<Curso> buscarCursos(String texto, String nivel);
	
	Curso obtenerCurso(int idCurso);
	
	int actualizarCurso(Curso curso);
	
	int eliminarCurso(int idCurso);
	
	
}
