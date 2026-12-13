package tags;

import java.io.IOException;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

public class NivelTag extends TagSupport {

	private static final long serialVersionUID = 1L;

	// Atributo de la etiqueta: <ct:nivel valor="basico"/>
	private String valor = "";

	public String getValor() {
		return valor;
	}

	public void setValor(String valor) {
		this.valor = valor;
	}

	@Override
	public int doStartTag() throws JspException {
		String color;
		String texto = valor;
		switch (valor) {
		case "basico":
			color = "success";
			texto = "Básico";
			break;
		case "intermedio":
			color = "warning";
			texto = "Intermedio";
			break;
		case "avanzado":
			color = "danger";
			texto = "Avanzado";
			break;
		default:
			color = "secondary";
		}

		try {
			JspWriter out = pageContext.getOut();
			out.print("<span class='badge text-bg-" + color + "'>" + texto + "</span>");
		} catch (IOException e) {
			throw new JspException("Error en NivelTag: " + e.getMessage());
		}
		return SKIP_BODY;
	}

	@Override
	public int doEndTag() throws JspException {
		return EVAL_PAGE;
	}

}
