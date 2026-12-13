package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DAOFactory;
import interfaces.CursoInterface;

// Paginas publicas: portada y catalogo. No piden iniciar sesion
@WebServlet("/InicioServlet")
public class InicioServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private CursoInterface modelo = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getCurso();

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		if ("catalogo".equals(request.getParameter("type"))) {
			String texto = limpiar(request.getParameter("texto"));
			String nivel = limpiar(request.getParameter("nivel"));
			request.setAttribute("cursos", modelo.buscarCursos(texto, nivel));
			request.getRequestDispatcher("catalogo.jsp").forward(request, response);
		} else {
			request.setAttribute("cursos", modelo.listarCursos());
			request.getRequestDispatcher("index.jsp").forward(request, response);
		}
	}

	private String limpiar(String valor) {
		return valor == null ? "" : valor.trim();
	}

}
