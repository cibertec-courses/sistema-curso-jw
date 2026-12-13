package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DAOFactory;
import interfaces.ReporteInterface;
import utils.Periodo;

// Panel principal y reportes del personal. La sesion la revisa SesionFilter
@WebServlet("/ReporteServlet")
public class ReporteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private ReporteInterface modelo = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getReporte();

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String periodo = Periodo.elegir(request, modelo.listarPeriodos());

		String type = request.getParameter("type");
		if (type == null) {
			type = "panel";
		}

		switch (type) {
		case "cursos":
			request.setAttribute("data", modelo.listarCursos(periodo));
			mostrar("reporteCursos.jsp", request, response);
			break;
		case "ingresos":
			request.setAttribute("resumen", modelo.obtenerResumen(periodo));
			request.setAttribute("data", modelo.listarBoletas(periodo));
			mostrar("reporteIngresos.jsp", request, response);
			break;
		default:
			request.setAttribute("resumen", modelo.obtenerResumen(periodo));
			request.setAttribute("cursos", modelo.listarCursos(periodo));
			request.setAttribute("boletas", modelo.listarBoletas(periodo));
			mostrar("principal.jsp", request, response);
		}
	}

	private void mostrar(String pagina, HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher(pagina).forward(request, response);
	}

}
