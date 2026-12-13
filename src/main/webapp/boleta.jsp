<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:if test="${boleta == null}">
	<c:redirect url="MatriculaServlet?type=misMatriculas" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Boleta ${boleta.idBoleta}</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">
		<div class="row justify-content-center">
			<div class="col-lg-8">

				<div class="d-flex justify-content-between mb-3 no-imprimir">
					<a href="MatriculaServlet?type=misMatriculas" class="btn btn-outline-secondary">Volver</a>
					<button type="button" class="btn btn-primary" onclick="window.print()"><i class="bi bi-printer"></i> Imprimir / PDF</button>
				</div>

				<div class="card shadow-sm">
					<div class="card-body p-4">

						<div class="d-flex justify-content-between border-bottom pb-3 mb-3">
							<h1 class="h4 card-title mb-0"><i class="bi bi-mortarboard-fill"></i> Sistema de Cursos</h1>
							<div class="text-end">
								<strong>Boleta N.° ${boleta.idBoleta}</strong><br>
								<small class="text-muted">${boleta.fechaTexto}</small>
							</div>
						</div>

						<div class="row g-3 mb-4">
							<div class="col-sm-6 dato"><small>Alumno</small><strong>${sessionScope.alumnoLogueado.nombreCompleto}</strong></div>
							<div class="col-sm-3 dato"><small>Código</small><strong>${sessionScope.alumnoLogueado.codigo}</strong></div>
							<div class="col-sm-3 dato"><small>Periodo</small><strong>${boleta.periodo}</strong></div>
						</div>

						<div class="table-responsive">
						<table class="table">
							<thead>
								<tr>
									<th>Código</th>
									<th>Curso</th>
									<th>Docente</th>
									<th class="text-end">Costo (S/)</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="item" items="${boleta.cursos}">
									<tr>
										<td>${item.codigo}</td>
										<td><c:out value="${item.nombre}" /></td>
										<td>${item.docente.nombreCompleto}</td>
										<td class="text-end"><fmt:formatNumber value="${item.costo}" pattern="0.00" /></td>
									</tr>
								</c:forEach>
							</tbody>
							<tfoot>
								<tr>
									<th colspan="3" class="text-end">Total</th>
									<th class="text-end"><fmt:formatNumber value="${boleta.total}" pattern="0.00" /></th>
								</tr>
							</tfoot>
						</table>
						</div>

					</div>
				</div>

			</div>
		</div>
	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
