package servlet;

import dao.DAOFactory;
import entidades.Alumno;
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
        resp.setCharacterEncoding("UTF-8");

        // Solo un alumno con sesion iniciada puede matricularse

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
            default:
                listar(req, resp, alumno);
        }


    }

    private void registrarAjax(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws IOException {
        boolean ok = false;

        String mensaje;
        String[] marcados = req.getParameterValues("chkCurso");
        if (marcados == null || marcados.length == 0) {
            mensaje = "Seleccione un curso";
        } else {
            List<Integer> cursos = new ArrayList<>();
            for (String id : marcados) {
                cursos.add(Integer.parseInt(id));
            }

            int idBoleta = modelo.matricular(alumno.getIdAlumno(), Constantes.PERIODO_MATRICULA, cursos);
            if(idBoleta == 0) {
                mensaje = "No se completo la matricula y no se guardo ningun curso. Revise las vacantes";
            }else{
                ok = true;
                mensaje = "Matricula registrado exitosamente. Boleta Nro. "+idBoleta;
                req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));

            }

        }
        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().print("{\"ok\": " + ok + ", \"mensaje\": \"" + mensaje + "\"}");

    }

    private void listar(HttpServletRequest req, HttpServletResponse resp, Alumno alumno) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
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

            req.setAttribute("error", "No se completo la matricula y no se guardo ningun curso. Revise las vacantes");
            listar(req, resp, alumno);
            return;
        }

        req.getSession().setAttribute(Constantes.SESION_CURSOS_ALUMNO, modeloAlumno.listarCursos(alumno.getIdAlumno()));
        resp.sendRedirect("MatriculaServlet?type=list&boleta=" + idBoleta);
    }
}
