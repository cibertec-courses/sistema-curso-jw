package entidades;

import java.io.Serializable;

// Un curso en el que esta matriculado el alumno (el curso trae su docente)
public class Matricula implements Serializable {

	private static final long serialVersionUID = 1L;

	private int idMatricula;
	private int idBoleta;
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

    public int getIdMatricula() {
        return idMatricula;
    }

    public void setIdMatricula(int idMatricula) {
        this.idMatricula = idMatricula;
    }

    public int getIdBoleta() {
        return idBoleta;
    }

    public void setIdBoleta(int idBoleta) {
        this.idBoleta = idBoleta;
    }
}
