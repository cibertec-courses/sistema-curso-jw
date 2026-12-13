<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:if test="${data == null}">
	<c:redirect url="ReporteServlet?type=ingresos" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Reporte de ingresos</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Ingresos por matrícula</h1>
				<p>Boletas emitidas en el periodo ${periodo}</p>
			</div>
			<%@ include file="/WEB-INF/periodo.jspf" %>
		</div>

		<div class="row g-3 mb-4">
			<div class="col-md-4">
				<div class="card indicador">
					<i class="bi bi-cash-stack"></i>
					<div><small>Total de ingresos</small><strong>S/ <fmt:formatNumber value="${resumen.ingresos}" pattern="#,##0.00" /></strong></div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card indicador">
					<i class="bi bi-receipt"></i>
					<div><small>Boletas</small><strong>${data.size()}</strong></div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card indicador">
					<i class="bi bi-check2-square"></i>
					<div><small>Matrículas</small><strong>${resumen.matriculas}</strong></div>
				</div>
			</div>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">
				<table class="table table-hover tabla-datos" data-exportar="Ingresos por matrícula ${periodo}" data-vacio="No hay boletas en este periodo.">
					<thead>
						<tr>
							<th>Boleta</th>
							<th>Fecha</th>
							<th>Código</th>
							<th>Alumno</th>
							<th>Carrera</th>
							<th>Cursos</th>
							<th>Total (S/)</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${data}">
							<tr>
								<td>${item.idBoleta}</td>
								<td data-order="${item.fecha}">${item.fechaTexto}</td>
								<td>${item.alumno.codigo}</td>
								<td>${item.alumno.nombreCompleto}</td>
								<td>${item.alumno.carrera.nombre}</td>
								<td>${item.cantidad}</td>
								<td><fmt:formatNumber value="${item.total}" pattern="0.00" /></td>
							</tr>
						</c:forEach>
					</tbody>
					<tfoot>
						<tr>
							<th></th>
							<th></th>
							<th></th>
							<th></th>
							<th></th>
							<th>Total</th>
							<th><fmt:formatNumber value="${resumen.ingresos}" pattern="0.00" /></th>
						</tr>
					</tfoot>
				</table>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
