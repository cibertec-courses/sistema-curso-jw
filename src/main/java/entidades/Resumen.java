package entidades;

import java.io.Serializable;

// Totales que se muestran en el panel principal
public class Resumen implements Serializable {

	private static final long serialVersionUID = 1L;

	private int alumnos;
	private int docentes;
	private int cursos;
	private int matriculas;
	private double ingresos;

	public int getAlumnos() {
		return alumnos;
	}

	public void setAlumnos(int alumnos) {
		this.alumnos = alumnos;
	}

	public int getDocentes() {
		return docentes;
	}

	public void setDocentes(int docentes) {
		this.docentes = docentes;
	}

	public int getCursos() {
		return cursos;
	}

	public void setCursos(int cursos) {
		this.cursos = cursos;
	}

	public int getMatriculas() {
		return matriculas;
	}

	public void setMatriculas(int matriculas) {
		this.matriculas = matriculas;
	}

	public double getIngresos() {
		return ingresos;
	}

	public void setIngresos(double ingresos) {
		this.ingresos = ingresos;
	}
}
