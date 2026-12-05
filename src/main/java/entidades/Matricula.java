package entidades;

// Un curso en el que esta matriculado el alumno (el curso trae su docente)
public class Matricula {

	private Curso curso;
	private String periodo;

	public Curso getCurso() {
		return curso;
	}

	public void setCurso(Curso curso) {
		this.curso = curso;
	}

	public String getPeriodo() {
		return periodo;
	}

	public void setPeriodo(String periodo) {
		this.periodo = periodo;
	}

}
