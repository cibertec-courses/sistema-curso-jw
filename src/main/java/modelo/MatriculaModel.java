package modelo;

import entidades.Curso;
import entidades.Docente;
import interfaces.MatriculaInterface;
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

    private void actulizarTotal(Connection cn, int idBoleta) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_actualizar_total_boleta (?)}")) {
            cs.setInt(1, idBoleta);
            cs.executeUpdate();
        }
    }

    private void registrarCurso(Connection cn, int idBoleta, int idAlumno, int idCurso, String periodo) throws SQLException {
        try (CallableStatement cs = cn.prepareCall("{call sp_registrar_matricula(?,?,?,?) }")){
            cs.setInt(1, idBoleta);
            cs.setInt(2, idAlumno);
            cs.setInt(3, idCurso);
            cs.setString(4, periodo);
            cs.executeUpdate();

        }
    }

    private void descontarVacantes(Connection cn, int idCurso) throws SQLException {
        try(CallableStatement cs = cn.prepareCall("{call sp_descontar_vacante(?)}")){
            cs.setInt(1, idCurso);
            if(cs.executeUpdate() == 0){
                throw  new SQLException("El curso "+ idCurso+" no tiene vacante");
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
