package modelo;

import entidades.Alumno;
import entidades.Boleta;
import entidades.Curso;
import entidades.Docente;
import entidades.Matricula;
import interfaces.MatriculaInterface;
import utils.Constantes;
import utils.MySQLConnection;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MatriculaModel implements MatriculaInterface {

    @Override
    public List<Curso> listarDisponibles(int idAlumno, String periodo) {
        List<Curso> cursos = new ArrayList<>();
        try (Connection cn = MySQLConnection.getConnection();
             CallableStatement cs = cn.prepareCall("{ call sp_listar_cursos_disponibles(?,?)}")) {
            cs.setInt(1, idAlumno);
            cs.setString(2, periodo);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    Docente docente = new Docente();
                    docente.setNombreCompleto(rs.getString("docente"));
                    Curso curso = new Curso();
                    curso.setIdCurso(rs.getInt("idCurso"));
                    curso.setCodigo(rs.getString("codigo"));
                    curso.setNombre(rs.getString("nombre"));
                    curso.setNivel(rs.getString("nivel"));
                    curso.setVacantes(rs.getInt("vacantes"));
                    curso.setCosto(rs.getDouble("costo"));
                    curso.setDocente(docente);
                    cursos.add(curso);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cursos;
    }

    @Override
    public int matricular(int idAlumno, String periodo, List<Integer> cursos) {
        try (Connection cn = MySQLConnection.getConnection()) {
            cn.setAutoCommit(false); // 1. inicia la transaction
            try {
                int idBoleta = registrarBoleta(cn, idAlumno, periodo);
                for (int idCurso : cursos) {
                    descontarVacantes(cn, idCurso);
                    registrarCurso(cn, idBoleta, idAlumno, idCurso, periodo);
                }
                actulizarTotal(cn, idBoleta);
                cn.commit(); // 2. salio bien? -> guardamos
                System.out.println("COMMIT  : bolete " + idBoleta);
                return idBoleta;
            } catch (Exception e) {
                cn.rollback();// fallo algo ? -> deshace la accion
                System.out.println("ROLLBACK   : " + e.getMessage());
            }

        } catch (Exception e) {
            e.printStackTrace();

        }
        return 0;
    }

    @Override
    public List<Matricula> listarMatriculas(int idAlumno, String periodo) {
        List<Matricula> matriculas = new ArrayList<>();
        try (Connection cn = MySQLConnection.getConnection();
             CallableStatement cs = cn.prepareCall("{call sp_listar_matriculas_alumno(?,?)}")) {
            cs.setInt(1, idAlumno);
            cs.setString(2, periodo);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    Docente docente = new Docente();
                    docente.setNombreCompleto(rs.getString("docente"));

                    Curso curso = new Curso();
                    curso.setCodigo(rs.getString("codigo"));
                    curso.setNombre(rs.getString("nombre"));
                    curso.setNivel(rs.getString("nivel"));
                    curso.setCosto(rs.getDouble("costo"));
                    curso.setDocente(docente);

                    Matricula matricula = new Matricula();
                    matricula.setIdMatricula(rs.getInt("idMatricula"));
                    matricula.setIdBoleta(rs.getInt("idBoleta"));
                    matricula.setPeriodo(periodo);
                    matricula.setCurso(curso);
                    matriculas.add(matricula);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return matriculas;
    }

    @Override
    public boolean anular(int idAlumno, int idMatricula) {
        try (Connection cn = MySQLConnection.getConnection()) {
            cn.setAutoCommit(false);
            try {
                int[] datos = obtenerMatricula(cn, idAlumno, idMatricula);
                int idCurso = datos[0];
                int idBoleta = datos[1];

                eliminarMatricula(cn, idAlumno, idMatricula);
                devolverVacante(cn, idCurso);
                actulizarTotal(cn, idBoleta);

                cn.commit();
                System.out.println("COMMIT   : Matricula " + idMatricula + " anulada");
                return true;
            } catch (Exception e) {
                cn.rollback();
                System.out.println("ROLLBACK : " + e.getMessage());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public Boleta obtenerBoleta(int idAlumno, int idBoleta) {
        Boleta boleta = null;
        try (Connection cn = MySQLConnection.getConnection();
             CallableStatement cs = cn.prepareCall("{call sp_obtener_boleta(?,?)}")) {
            cs.setInt(1, idBoleta);
            cs.setInt(2, idAlumno);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    // La cabecera se repite en cada fila: se lee solo en la primera
                    if (boleta == null) {
                        boleta = new Boleta();
                        boleta.setIdBoleta(rs.getInt("idBoleta"));
                        boleta.setPeriodo(rs.getString("periodo"));
                        boleta.setFecha(rs.getTimestamp("fecha").toLocalDateTime());
                        boleta.setTotal(rs.getDouble("total"));
                    }
                    Docente docente = new Docente();
                    docente.setNombreCompleto(rs.getString("docente"));

                    Curso curso = new Curso();
                    curso.setCodigo(rs.getString("codigo"));
                    curso.setNombre(rs.getString("nombre"));
                    curso.setCosto(rs.getDouble("costo"));
                    curso.setDocente(docente);
                    boleta.getCursos().add(curso);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return boleta;
    }

    @Override
    public List<Matricula> listarAlumnos(int idCurso, String periodo) {
        List<Matricula> lista = new ArrayList<>();
        try (Connection cn = MySQLConnection.getConnection();
             CallableStatement cs = cn.prepareCall("{call sp_listar_alumnos_curso(?,?)}")) {
            cs.setInt(1, idCurso);
            cs.setString(2, periodo);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    Alumno alumno = new Alumno();
                    alumno.setCodigo(rs.getString("codigo"));
                    alumno.setNombres(rs.getString("nombres"));
                    alumno.setApellidos(rs.getString("apellidos"));
                    alumno.setCorreo(rs.getString("correo"));

                    Matricula m = new Matricula();
                    m.setIdMatricula(rs.getInt("idMatricula"));
                    m.setAlumno(alumno);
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

    // Transaccion: se guardan todas las notas o ninguna
    @Override
    public boolean guardarNotas(int idCurso, List<Matricula> notas) {
        try (Connection cn = MySQLConnection.getConnection()) {
            cn.setAutoCommit(false);
            try {
                for (Matricula m : notas) {
                    registrarNota(cn, idCurso, m);
                }
                cn.commit();
                System.out.println("COMMIT   : " + notas.size() + " notas del curso " + idCurso);
                return true;
            } catch (Exception e) {
                cn.rollback();
                System.out.println("ROLLBACK : " + e.getMessage());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    private void registrarNota(Connection cn, int idCurso, Matricula m) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_registrar_nota(?,?,?)}")) {
            cs.setInt(1, m.getIdMatricula());
            cs.setInt(2, idCurso);
            if (m.getNota() == null) {
                cs.setNull(3, java.sql.Types.DECIMAL);
            } else {
                cs.setDouble(3, m.getNota());
            }
            cs.executeUpdate();
        }
    }

    private int[] obtenerMatricula(Connection cn, int idAlumno, int idMatricula) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_obtener_matricula(?,?,?)}")) {
            cs.setInt(1, idMatricula);
            cs.setInt(2, idAlumno);
            cs.setString(3, Constantes.PERIODO_MATRICULA);
            try (ResultSet rs = cs.executeQuery()) {
                if (!rs.next()) {
                    throw new SQLException("La matricula " + idMatricula + " no existe o no es del alumno");
                }
                return new int[]{rs.getInt("idCurso"), rs.getInt("idBoleta")};
            }
        }
    }

    private void eliminarMatricula(Connection cn, int idAlumno, int idMatricula) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_eliminar_matricula(?,?)}")) {
            cs.setInt(1, idMatricula);
            cs.setInt(2, idAlumno);
            if (cs.executeUpdate() == 0) {
                throw new SQLException("La matricula " + idMatricula + " ya fue anulada");
            }
        }
    }

    private void devolverVacante(Connection cn, int idCurso) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_devolver_vacante(?)}")) {
            cs.setInt(1, idCurso);
            cs.executeUpdate();
        }
    }

    private void actulizarTotal(Connection cn, int idBoleta) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_actualizar_total_boleta (?)}")) {
            cs.setInt(1, idBoleta);
            cs.executeUpdate();
        }
    }

    private void registrarCurso(Connection cn, int idBoleta, int idAlumno, int idCurso, String periodo) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_registrar_matricula(?,?,?,?) }")) {
            cs.setInt(1, idBoleta);
            cs.setInt(2, idAlumno);
            cs.setInt(3, idCurso);
            cs.setString(4, periodo);
            cs.executeUpdate();

        }
    }

    private void descontarVacantes(Connection cn, int idCurso) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_descontar_vacante(?)}")) {
            cs.setInt(1, idCurso);
            if (cs.executeUpdate() == 0) {
                throw new SQLException("El curso " + idCurso + " no tiene vacante");
            }
        }
    }

    private int registrarBoleta(Connection cn, int idAlumno, String periodo) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_registrar_boleta(?,?,?)}")) {
            cs.setInt(1, idAlumno);
            cs.setString(2, periodo);
            cs.registerOutParameter(3, java.sql.Types.INTEGER);
            cs.execute();
            return cs.getInt(3);
        }
    }
}
