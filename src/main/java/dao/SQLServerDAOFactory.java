package dao;

import interfaces.*;
import modelo.CursoSqlServerModel;

public class SQLServerDAOFactory extends DAOFactory {

	@Override
	public CursoInterface getCurso() {
		return new CursoSqlServerModel();
	}

	@Override
	public DocenteInterface getDocente() {
		return null;
	}

	@Override
	public UsuarioInterface getUsuario() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public AlumnoInterface getAlumno() {
		return null;
	}

	@Override
	public MatriculaInterface getMatricula() {
		return null;
	}

	@Override
	public ReporteInterface getReporte() {
		return null;
	}
}
