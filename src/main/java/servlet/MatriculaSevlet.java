package servlet;

import dao.DAOFactory;
import entidades.Alumno;
import entidades.Boleta;
import interfaces.AlumnoInterface;
import interfaces.MatriculaInterface;
import utils.Constantes;
import utils.SesionProject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/MatriculaServlet")
public class MatriculaSevlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MatriculaInterface modelo = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getMatricula();
    private AlumnoInterface modeloAlumno = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getAlumno();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        Alumno alumno = SesionProject.getAlumno(req);
        if (alumno == null) {
            resp.sendRedirect("loginAlumno.jsp");
            return;
        }

        String type = req.getParameter("type");
        if (type == null) {
            type = "list";
        }

        switch (type) {
            case "registrar":
                registrar(req, resp, alumno);
                break;
            case "ajax":
                registrarAjax(req, resp, alumno);
                break;
            case "misMatriculas":
                listarMatriculas(req, resp, alumno);
                break;
            case "misCursos":
                misCursos(req, resp, alumno);
                break;
            case "boleta":
                verBoleta(req, resp, alumno);
                break;
            case "anular":
                anular(req, resp, alumno);
                break;
            default:
                listar(req, resp, alumno);
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        req.setAttribute("periodo", Constantes.PERIODO_MATRICULA);
        req.setAttribute("data", modelo.listarDisponibles(alumno.getIdAlumno(), Constantes.PERIODO_MATRICULA));
        req.getRequestDispatcher("matricula.jsp").forward(req, resp);
    }

    private void registrar(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        String[] marcados = req.getParameterValues("chkCurso");
        if (marcados == null || marcados.length == 0) {
            req.setAttribute("error", "Seleccione al menos un curso");
            listar(req, resp, alumno);
            return;
        }

        List<Integer> cursos = new ArrayList<>();
        for (String id : marcados) {
            cursos.add(Integer.parseInt(id));
        }

        int idBoleta = modelo.matricular(alumno.getIdAlumno(), Constantes.PERIODO_MATRICULA, cursos);

        if (idBoleta == 0) {
            req.setAttribute("error", "No se completó la matrícula y no se guardó ningún curso. Revise las vacantes.");
            listar(req, resp, alumno);
            return;
        }

        req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));
        resp.sendRedirect("MatriculaServlet?type=list&boleta=" + idBoleta);
    }

    private void registrarAjax(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws IOException {
        boolean ok = false;
        String mensaje;

        String[] marcados = req.getParameterValues("chkCurso");
        if (marcados == null || marcados.length == 0) {
            mensaje = "Seleccione al menos un curso";
        } else {
            List<Integer> cursos = new ArrayList<>();
            for (String id : marcados) {
                cursos.add(Integer.parseInt(id));
            }

            int idBoleta = modelo.matricular(alumno.getIdAlumno(), Constantes.PERIODO_MATRICULA, cursos);

            if (idBoleta == 0) {
                mensaje = "No se completó la matrícula y no se guardó ningún curso. Revise las vacantes.";
            } else {
                ok = true;
                mensaje = "Matrícula registrada. Boleta N.° " + idBoleta;
                req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));
            }
        }

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().print("{\"ok\": " + ok + ", \"mensaje\": \"" + mensaje + "\"}");
    }

    private void listarMatriculas(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        req.setAttribute("periodo", Constantes.PERIODO_MATRICULA);
        req.setAttribute("data", modelo.listarMatriculas(alumno.getIdAlumno(), Constantes.PERIODO_MATRICULA));
        req.getRequestDispatcher("misMatriculas.jsp").forward(req, resp);
    }

    // Vuelve a leer los cursos para mostrar las notas que registro el docente
    private void misCursos(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));
        req.getRequestDispatcher("principalAlumno.jsp").forward(req, resp);
    }

    private void verBoleta(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        Boleta boleta = modelo.obtenerBoleta(alumno.getIdAlumno(), Integer.parseInt(req.getParameter("id")));
        if (boleta == null) {
            resp.sendRedirect("MatriculaServlet?type=misMatriculas");
            return;
        }
        req.setAttribute("boleta", boleta);
        req.getRequestDispatcher("boleta.jsp").forward(req, resp);
    }

    private void anular(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws IOException {
        int idMatricula = Integer.parseInt(req.getParameter("idMatricula"));
        boolean ok = modelo.anular(alumno.getIdAlumno(), idMatricula);
        String mensaje;

        if (ok) {
            mensaje = "Matrícula anulada";
            req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));
        } else {
            mensaje = "No se pudo anular la matrícula. No se hizo ningún cambio.";
        }

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().print("{\"ok\": " + ok + ", \"mensaje\": \"" + mensaje + "\"}");
    }
}