package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DAOFactory;
import entidades.Alumno;
import interfaces.AlumnoInterface;
import utils.SesionProject;

@WebServlet("/LoginAlumnoServlet")
public class LoginAlumnoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private AlumnoInterface modelo = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getAlumno();

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String type = request.getParameter("type");
		if (type == null) {
			type = "";
		}

		switch (type) {
		case "login":
			login(request, response);
			break;
		case "logout":
			logout(request, response);
			break;
		default:
			response.sendRedirect("loginAlumno.jsp");
		}
	}

	private void login(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String codigo = request.getParameter("txtCodigo");
		String clave = request.getParameter("txtClave");

		if (codigo == null || codigo.isBlank() || clave == null || clave.isBlank()) {
			volverAlLogin(request, response, "Ingrese su código y su clave");
			return;
		}

		Alumno alumno = modelo.login(codigo.trim(), clave);
		if (alumno == null) {
			volverAlLogin(request, response, "Código o clave incorrectos, o alumno inactivo");
			return;
		}

		// Primero se guarda en sesion (con el ultimo acceso anterior) y luego se registra el nuevo
		SesionProject.iniciarAlumno(request, alumno, modelo.listarCursos(alumno.getIdAlumno()));
		modelo.registrarAcceso(alumno.getIdAlumno());
		response.sendRedirect("MatriculaServlet?type=misCursos");
	}

	private void logout(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		SesionProject.cerrar(request);
		response.sendRedirect("loginAlumno.jsp?salir=1");
	}

	private void volverAlLogin(HttpServletRequest request, HttpServletResponse response, String mensaje) throws ServletException, IOException {
		request.setAttribute("mensaje", mensaje);
		request.getRequestDispatcher("loginAlumno.jsp").forward(request, response);
	}

}
