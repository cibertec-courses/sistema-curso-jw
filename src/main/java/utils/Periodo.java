package utils;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

public class Periodo {

	private Periodo() {
	}

	// Usa el periodo elegido en la pagina; si no hay, el mas reciente con matriculas.
	// Deja la lista y el elegido en el request para WEB-INF/periodo.jspf
	public static String elegir(HttpServletRequest request, List<String> periodos) {
		String periodo = request.getParameter("periodo");
		if (!periodos.contains(periodo)) {
			periodo = periodos.isEmpty() ? Constantes.PERIODO_MATRICULA : periodos.get(0);
		}
		request.setAttribute("periodos", periodos);
		request.setAttribute("periodo", periodo);
		return periodo;
	}
}
