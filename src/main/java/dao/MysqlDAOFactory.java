package dao;

import interfaces.*;
import modelo.*;

public class MysqlDAOFactory extends DAOFactory{

	@Override
	public CursoInterface getCurso() {
		// TODO Auto-generated method stub
		return new CursoModel();
	}

	@Override
	public DocenteInterface getDocente() {
		// TODO Auto-generated method stub
		return new DocenteModel();
	}

	@Override
	public UsuarioInterface getUsuario() {
		// TODO Auto-generated method stub
		return new UsuarioModel();
	}

	@Override
	public AlumnoInterface getAlumno() {
		return new AlumnoModel();
	}

	@Override
	public MatriculaInterface getMatricula() {
		return new MatriculaModel();
	}

	@Override
	public ReporteInterface getReporte() {
		return new ReporteModel();
	}
}
