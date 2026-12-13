package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DAOFactory;
import entidades.Curso;
import entidades.Docente;
import entidades.Matricula;
import interfaces.DocenteInterface;
import interfaces.MatriculaInterface;
import interfaces.ReporteInterface;
import utils.Periodo;
import utils.SesionProject;

// El docente ve los alumnos de sus cursos y registra las notas
@WebServlet("/NotaServlet")
public class NotaServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private DAOFactory fabrica = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
	private MatriculaInterface modelo = fabrica.getMatricula();
	private DocenteInterface modeloDocente = fabrica.getDocente();
	private ReporteInterface modeloReporte = fabrica.getReporte();

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Docente docente = SesionProject.getUsuario(request).getDocente();
		Curso curso = docente == null ? null : buscarCurso(docente.getIdDocente(), request.getParameter("id"));

		// Solo puede abrir los cursos que dicta
		if (curso == null) {
			response.sendRedirect("DocenteServlet?type=miscursos");
			return;
		}

		String periodo = Periodo.elegir(request, modeloReporte.listarPeriodos());

		if ("guardar".equals(request.getParameter("type"))) {
			boolean ok = guardar(request, curso.getIdCurso());
			response.sendRedirect("NotaServlet?id=" + curso.getIdCurso() + "&periodo=" + periodo + "&guardado=" + ok);
			return;
		}

		request.setAttribute("curso", curso);
		request.setAttribute("data", modelo.listarAlumnos(curso.getIdCurso(), periodo));
		request.getRequestDispatcher("notas.jsp").forward(request, response);
	}

	private boolean guardar(HttpServletRequest request, int idCurso) {
		String[] ids = request.getParameterValues("idMatricula");
		String[] notas = request.getParameterValues("nota");
		List<Matricula> lista = new ArrayList<>();

		try {
			for (int i = 0; i < ids.length; i++) {
				Matricula m = new Matricula();
				m.setIdMatricula(Integer.parseInt(ids[i]));
				if (!notas[i].isBlank()) { // vacia: todavia sin nota
					double nota = Double.parseDouble(notas[i]);
					if (!(nota >= 0 && nota <= 20)) {
						return false;
					}
					m.setNota(nota);
				}
				lista.add(m);
			}
		} catch (RuntimeException e) {
			return false; // llego algo que no es un numero
		}
		return modelo.guardarNotas(idCurso, lista);
	}

	private Curso buscarCurso(int idDocente, String id) {
		for (Curso c : modeloDocente.listarCursosDocente(idDocente)) {
			if (String.valueOf(c.getIdCurso()).equals(id)) {
				return c;
			}
		}
		return null;
	}

}
