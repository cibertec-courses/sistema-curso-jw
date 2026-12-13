package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DAOFactory;
import entidades.Alumno;
import entidades.Carrera;
import interfaces.AlumnoInterface;

// Mantenimiento de alumnos. La sesion la revisa SesionFilter
@WebServlet("/AlumnoServlet")
public class AlumnoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private AlumnoInterface modelo = DAOFactory.getDaoFactory(DAOFactory.MYSQL).getAlumno();

	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String type = request.getParameter("type");
		if (type == null) {
			type = "list";
		}

		switch (type) {
		case "get":
			request.setAttribute("alumno", modelo.obtenerAlumno(Integer.parseInt(request.getParameter("id"))));
			listar(request, response);
			break;
		case "register":
			guardar(request, response, 0);
			break;
		case "update":
			guardar(request, response, Integer.parseInt(request.getParameter("txtId")));
			break;
		case "estado":
			cambiarEstado(request, response);
			break;
		default:
			listar(request, response);
		}
	}

	private void listar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setAttribute("data", modelo.listarAlumnos());
		request.setAttribute("carreras", modelo.listarCarreras());
		request.getRequestDispatcher("gestion-alumnos.jsp").forward(request, response);
	}

	// id = 0 registra; otro valor actualiza
	private void guardar(HttpServletRequest request, HttpServletResponse response, int id) throws ServletException, IOException {
		Alumno alumno = leerFormulario(request);
		alumno.setIdAlumno(id);

		String error = validar(alumno);
		if (error == null) {
			int filas = id == 0 ? modelo.registrarAlumno(alumno) : modelo.actualizarAlumno(alumno);
			if (filas == 0) {
				error = "No se pudo guardar. Verifique que el código y el correo no estén en uso.";
			}
		}

		if (error == null) {
			request.setAttribute("exito", "Alumno " + alumno.getNombreCompleto() + " guardado correctamente.");
		} else {
			request.setAttribute("mensaje", error);
			request.setAttribute("alumno", alumno); // conserva lo escrito en el formulario
		}
		listar(request, response);
	}

	private void cambiarEstado(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id"));
		if (modelo.cambiarEstado(id) == 1) {
			request.setAttribute("exito", "Estado del alumno actualizado.");
		} else {
			request.setAttribute("mensaje", "No se pudo cambiar el estado del alumno.");
		}
		listar(request, response);
	}

	private Alumno leerFormulario(HttpServletRequest request) {
		Carrera carrera = new Carrera();
		carrera.setIdCarrera(Integer.parseInt(request.getParameter("txtCarrera")));

		Alumno a = new Alumno();
		a.setCodigo(request.getParameter("txtCodigo").trim().toLowerCase());
		a.setNombres(request.getParameter("txtNombres").trim());
		a.setApellidos(request.getParameter("txtApellidos").trim());
		a.setCorreo(request.getParameter("txtCorreo").trim().toLowerCase());
		a.setCiclo(Integer.parseInt(request.getParameter("txtCiclo")));
		a.setCarrera(carrera);
		return a;
	}

	private String validar(Alumno a) {
		String letras = "^[A-Za-zÁÉÍÓÚÜáéíóúüÑñ ]{2,50}$";
		if (!a.getCodigo().matches("^i\\d{9}$")) {
			return "El código debe ser la letra i y 9 números. Ejemplo: i202610001";
		}
		if (!a.getNombres().matches(letras) || !a.getApellidos().matches(letras)) {
			return "Nombres y apellidos: solo letras y espacios (2 a 50 caracteres).";
		}
		if (!a.getCorreo().matches("^[a-z0-9]+([._-][a-z0-9]+)*@cibertec\\.edu\\.pe$")) {
			return "El correo debe terminar en @cibertec.edu.pe";
		}
		if (a.getCiclo() < 1 || a.getCiclo() > 6) {
			return "El ciclo debe estar entre 1 y 6.";
		}
		return null;
	}

}
