package tags;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

public class FechaTag extends TagSupport {

	private static final long serialVersionUID = 1L;

	// Se ejecuta al encontrar la etiqueta de apertura <ct:fecha>
	@Override
	public int doStartTag() throws JspException {
		try {
			JspWriter out = pageContext.getOut();
			out.print(LocalDate.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")));
		} catch (IOException e) {
			throw new JspException("Error en FechaTag: " + e.getMessage());
		}
		return SKIP_BODY;
	}

	// Se ejecuta al cerrar la etiqueta
	@Override
	public int doEndTag() throws JspException {
		return EVAL_PAGE;
	}

}
