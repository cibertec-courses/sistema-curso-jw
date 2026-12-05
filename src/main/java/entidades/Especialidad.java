package entidades;

import java.io.Serializable;

public class Especialidad implements Serializable {

	private static final long serialVersionUID = 1L;
	private int idEspecialidad;
	private String nombre;
	public int getIdEspecialidad() {
		return idEspecialidad;
	}
	public void setIdEspecialidad(int idEspecialidad) {
		this.idEspecialidad = idEspecialidad;
	}
	public String getNombre() {
		return nombre;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	
}
