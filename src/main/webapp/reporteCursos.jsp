<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>

<c:if test="${data == null}">
	<c:redirect url="ReporteServlet?type=cursos" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Reporte de matrículas por curso</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Matrículas por curso</h1>
				<p>Alumnos, promedio de notas e ingresos del periodo ${periodo}</p>
			</div>
			<%@ include file="/WEB-INF/periodo.jspf" %>
		</div>

		<div class="card shadow-sm mb-4">
			<div class="card-body">
				<h5 class="card-title mb-3">Los 10 cursos con más alumnos</h5>
				<div class="grafico"><canvas id="grafico" role="img" aria-label="Alumnos matriculados por curso"></canvas></div>
			</div>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">
				<table id="tablaReporte" class="table table-hover tabla-datos" data-exportar="Matrículas por curso ${periodo}" data-vacio="No hay matrículas en este periodo.">
					<thead>
						<tr>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th>Docente</th>
							<th>Alumnos</th>
							<th>Promedio</th>
							<th>Ingresos (S/)</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${data}">
							<tr data-curso="<c:out value="${item.curso.nombre}" />" data-alumnos="${item.alumnos}">
								<td>${item.curso.codigo}</td>
								<td><c:out value="${item.curso.nombre}" /></td>
								<td><ct:nivel valor="${item.curso.nivel}" /></td>
								<td>${item.curso.docente.nombreCompleto}</td>
								<td>${item.alumnos}</td>
								<td>
									<c:choose>
										<c:when test="${item.promedio == null}">Sin notas</c:when>
										<c:otherwise><fmt:formatNumber value="${item.promedio}" pattern="0.0" /></c:otherwise>
									</c:choose>
								</td>
								<td><fmt:formatNumber value="${item.ingresos}" pattern="0.00" /></td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
	<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js"></script>
	<script>
		$(function () {
			// El grafico lee los datos de las filas de la tabla (data-curso y data-alumnos)
			const filas = $('#tablaReporte').DataTable().rows().nodes().toArray().slice(0, 10);

			new Chart(document.getElementById('grafico'), {
				type: 'bar',
				data: {
					labels: filas.map(fila => fila.dataset.curso),
					datasets: [{
						label: 'Alumnos',
						data: filas.map(fila => Number(fila.dataset.alumnos)),
						backgroundColor: '#0d3b66',
						borderRadius: 4
					}]
				},
				options: {
					indexAxis: 'y',
					maintainAspectRatio: false,
					plugins: { legend: { display: false } },
					scales: { x: { beginAtZero: true, ticks: { precision: 0 } } }
				}
			});
		});
	</script>
</body>
</html>
