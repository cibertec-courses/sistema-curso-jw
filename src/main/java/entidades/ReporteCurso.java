package entidades;

import java.io.Serializable;

// Una fila del reporte de matriculas por curso
public class ReporteCurso implements Serializable {

	private static final long serialVersionUID = 1L;

	private Curso curso;
	private int alumnos;
	private Double promedio; // null si todavia no hay notas
	private double ingresos;

	public Curso getCurso() {
		return curso;
	}

	public void setCurso(Curso curso) {
		this.curso = curso;
	}

	public int getAlumnos() {
		return alumnos;
	}

	public void setAlumnos(int alumnos) {
		this.alumnos = alumnos;
	}

	public Double getPromedio() {
		return promedio;
	}

	public void setPromedio(Double promedio) {
		this.promedio = promedio;
	}

	public double getIngresos() {
		return ingresos;
	}

	public void setIngresos(double ingresos) {
		this.ingresos = ingresos;
	}
}
