package interfaces;

import java.util.List;

import entidades.Boleta;
import entidades.ReporteCurso;
import entidades.Resumen;

public interface ReporteInterface {

	List<String> listarPeriodos();

	Resumen obtenerResumen(String periodo);

	List<ReporteCurso> listarCursos(String periodo);

	List<Boleta> listarBoletas(String periodo);
}
