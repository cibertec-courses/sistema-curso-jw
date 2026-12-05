package entidades;

import java.io.Serializable;

public class Carrera implements Serializable {

	private static final long serialVersionUID = 1L;

	private int idCarrera;
	private String nombre;

	public int getIdCarrera() {
		return idCarrera;
	}

	public void setIdCarrera(int idCarrera) {
		this.idCarrera = idCarrera;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

}
