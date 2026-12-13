package filtros;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import entidades.Usuario;
import utils.Constantes;
import utils.SesionProject;

// Se ejecuta antes de los servlets del personal: revisa la sesion y el rol
@WebFilter(urlPatterns = { "/CursoServlet", "/DocenteServlet", "/AlumnoServlet", "/ReporteServlet", "/NotaServlet", "/UsuarioServlet" })
public class SesionFilter implements Filter {

	@Override
	public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
		HttpServletRequest request = (HttpServletRequest) req;
		HttpServletResponse response = (HttpServletResponse) resp;

		// Debe ir antes de leer cualquier parametro
		request.setCharacterEncoding("UTF-8");

		Usuario usuario = SesionProject.getUsuario(request);
		if (usuario == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		boolean esDocente = Constantes.ROL_DOCENTE_STRING.equals(usuario.getRol().getNombre());
		if (esDocente && !permitidoDocente(request)) {
			response.sendRedirect("DocenteServlet?type=miscursos");
			return;
		}

		chain.doFilter(request, response); // todo bien: continua al servlet
	}

	// El docente solo ve sus cursos, sus notas y sus datos
	private boolean permitidoDocente(HttpServletRequest request) {
		String ruta = request.getServletPath();
		return ruta.equals("/NotaServlet")
				|| ruta.equals("/UsuarioServlet")
				|| (ruta.equals("/DocenteServlet") && "miscursos".equals(request.getParameter("type")));
	}

}
