package modelo;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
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
					a = mapear(rs);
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
					double nota = rs.getDouble("nota");
					if (!rs.wasNull()) {
						m.setNota(nota);
					}
					lista.add(m);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public List<Alumno> listarAlumnos() {
		List<Alumno> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_listar_alumnos()}");
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				Alumno a = mapear(rs);
				a.setActivo(rs.getBoolean("estado"));
				lista.add(a);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public Alumno obtenerAlumno(int idAlumno) {
		Alumno a = null;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_obtener_alumno(?)}")) {
			cs.setInt(1, idAlumno);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					a = mapear(rs);
					a.setActivo(rs.getBoolean("estado"));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return a;
	}

	@Override
	public int registrarAlumno(Alumno alumno) {
		int value = 0;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_registrar_alumno(?,?,?,?,?,?)}")) {
			cs.setString(1, alumno.getCodigo());
			cs.setString(2, alumno.getNombres());
			cs.setString(3, alumno.getApellidos());
			cs.setString(4, alumno.getCorreo());
			cs.setInt(5, alumno.getCarrera().getIdCarrera());
			cs.setInt(6, alumno.getCiclo());
			value = cs.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return value;
	}

	@Override
	public int actualizarAlumno(Alumno alumno) {
		int value = 0;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_actualizar_alumno(?,?,?,?,?,?,?)}")) {
			cs.setInt(1, alumno.getIdAlumno());
			cs.setString(2, alumno.getCodigo());
			cs.setString(3, alumno.getNombres());
			cs.setString(4, alumno.getApellidos());
			cs.setString(5, alumno.getCorreo());
			cs.setInt(6, alumno.getCarrera().getIdCarrera());
			cs.setInt(7, alumno.getCiclo());
			value = cs.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return value;
	}

	@Override
	public int cambiarEstado(int idAlumno) {
		int value = 0;
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_cambiar_estado_alumno(?)}")) {
			cs.setInt(1, idAlumno);
			value = cs.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return value;
	}

	@Override
	public List<Carrera> listarCarreras() {
		List<Carrera> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_listar_carreras()}");
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				Carrera c = new Carrera();
				c.setIdCarrera(rs.getInt("idCarrera"));
				c.setNombre(rs.getString("nombre"));
				lista.add(c);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	private Alumno mapear(ResultSet rs) throws SQLException {
		Carrera carrera = new Carrera();
		carrera.setIdCarrera(rs.getInt("idCarrera"));
		carrera.setNombre(rs.getString("carrera"));

		Alumno a = new Alumno();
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
		return a;
	}

}
