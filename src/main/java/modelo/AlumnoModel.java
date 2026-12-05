package modelo;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import entidades.Alumno;
import entidades.Carrera;
import entidades.Curso;
import entidades.Docente;
import entidades.Matricula;
import interfaces.AlumnoInterface;
import utils.MySQLConnection;

public class AlumnoModel implements AlumnoInterface {

	@Override
	public Alumno login(String codigo, String clave) {
		Alumno a = null;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_login_alumno(?,?)}")) {
			cs.setString(1, codigo);
			cs.setString(2, clave);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					Carrera carrera = new Carrera();
					carrera.setIdCarrera(rs.getInt("idCarrera"));
					carrera.setNombre(rs.getString("carrera"));

					a = new Alumno();
					a.setIdAlumno(rs.getInt("idAlumno"));
					a.setCodigo(rs.getString("codigo"));
					a.setNombres(rs.getString("nombres"));
					a.setApellidos(rs.getString("apellidos"));
					a.setCorreo(rs.getString("correo"));
					a.setCiclo(rs.getInt("ciclo"));
					a.setCarrera(carrera);

					Timestamp acceso = rs.getTimestamp("ultimoAcceso");
					if (acceso != null) {
						a.setUltimoAcceso(acceso.toLocalDateTime());
					}
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return a;
	}

	@Override
	public int registrarAcceso(int idAlumno) {
		int value = 0;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_registrar_acceso_alumno(?)}")) {
			cs.setInt(1, idAlumno);
			value = cs.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return value;
	}

	@Override
	public List<Matricula> listarCursos(int idAlumno) {
		List<Matricula> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_listar_cursos_alumno(?)}")) {
			cs.setInt(1, idAlumno);
			try (ResultSet rs = cs.executeQuery()) {
				while (rs.next()) {
					Docente docente = new Docente();
					docente.setNombreCompleto(rs.getString("docente"));

					Curso curso = new Curso();
					curso.setCodigo(rs.getString("codigo"));
					curso.setNombre(rs.getString("nombre"));
					curso.setNivel(rs.getString("nivel"));
					curso.setDocente(docente);

					Matricula m = new Matricula();
					m.setCurso(curso);
					m.setPeriodo(rs.getString("periodo"));
					lista.add(m);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

}
