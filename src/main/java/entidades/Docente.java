package entidades;

import java.io.Serializable;

import java.time.LocalDate;

public class Docente implements Serializable {

	private static final long serialVersionUID = 1L;
	
	private int idDocente;
	private String nombreCompleto;
	private String correo;
	private Especialidad especialidad;
	private int horasSemanales; 
	private double tarifaHora;
	private LocalDate fechaIngreso;
	public int getIdDocente() {
		return idDocente;
	}
	public void setIdDocente(int idDocente) {
		this.idDocente = idDocente;
	}
	public String getNombreCompleto() {
		return nombreCompleto;
	}
	public void setNombreCompleto(String nombreCompleto) {
		this.nombreCompleto = nombreCompleto;
	}
	public String getCorreo() {
		return correo;
	}
	public void setCorreo(String correo) {
		this.correo = correo;
	}
	public Especialidad getEspecialidad() {
		return especialidad;
	}
	public void setEspecialidad(Especialidad especialidad) {
		this.especialidad = especialidad;
	}
	public int getHorasSemanales() {
		return horasSemanales;
	}
	public void setHorasSemanales(int horasSemanales) {
		this.horasSemanales = horasSemanales;
	}
	public double getTarifaHora() {
		return tarifaHora;
	}
	public void setTarifaHora(double tarifaHora) {
		this.tarifaHora = tarifaHora;
	}
	public LocalDate getFechaIngreso() {
		return fechaIngreso;
	}
	public void setFechaIngreso(LocalDate fechaIngreso) {
		this.fechaIngreso = fechaIngreso;
	}
	
	

}
