package modelo;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import entidades.Alumno;
import entidades.Boleta;
import entidades.Carrera;
import entidades.Curso;
import entidades.Docente;
import entidades.ReporteCurso;
import entidades.Resumen;
import interfaces.ReporteInterface;
import utils.MySQLConnection;

public class ReporteModel implements ReporteInterface {

	@Override
	public List<String> listarPeriodos() {
		List<String> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_listar_periodos()}");
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				lista.add(rs.getString("periodo"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public Resumen obtenerResumen(String periodo) {
		Resumen r = new Resumen();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_resumen(?)}")) {
			cs.setString(1, periodo);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					r.setAlumnos(rs.getInt("alumnos"));
					r.setDocentes(rs.getInt("docentes"));
					r.setCursos(rs.getInt("cursos"));
					r.setMatriculas(rs.getInt("matriculas"));
					r.setIngresos(rs.getDouble("ingresos"));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return r;
	}

	@Override
	public List<ReporteCurso> listarCursos(String periodo) {
		List<ReporteCurso> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_reporte_cursos(?)}")) {
			cs.setString(1, periodo);
			try (ResultSet rs = cs.executeQuery()) {
				while (rs.next()) {
					Docente docente = new Docente();
					docente.setNombreCompleto(rs.getString("docente"));

					Curso curso = new Curso();
					curso.setCodigo(rs.getString("codigo"));
					curso.setNombre(rs.getString("nombre"));
					curso.setNivel(rs.getString("nivel"));
					curso.setDocente(docente);

					ReporteCurso r = new ReporteCurso();
					r.setCurso(curso);
					r.setAlumnos(rs.getInt("alumnos"));
					r.setIngresos(rs.getDouble("ingresos"));
					double promedio = rs.getDouble("promedio");
					if (!rs.wasNull()) {
						r.setPromedio(promedio);
					}
					lista.add(r);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public List<Boleta> listarBoletas(String periodo) {
		List<Boleta> lista = new ArrayList<>();
		try (Connection cn = MySQLConnection.getConnection();
				CallableStatement cs = cn.prepareCall("{call sp_reporte_boletas(?)}")) {
			cs.setString(1, periodo);
			try (ResultSet rs = cs.executeQuery()) {
				while (rs.next()) {
					Carrera carrera = new Carrera();
					carrera.setNombre(rs.getString("carrera"));

					Alumno alumno = new Alumno();
					alumno.setCodigo(rs.getString("codigo"));
					alumno.setNombres(rs.getString("nombres"));
					alumno.setApellidos(rs.getString("apellidos"));
					alumno.setCarrera(carrera);

					Boleta b = new Boleta();
					b.setIdBoleta(rs.getInt("idBoleta"));
					b.setPeriodo(periodo);
					b.setFecha(rs.getTimestamp("fecha").toLocalDateTime());
					b.setTotal(rs.getDouble("total"));
					b.setCantidad(rs.getInt("cursos"));
					b.setAlumno(alumno);
					lista.add(b);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

}
