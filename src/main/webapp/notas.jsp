<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${data == null}">
	<c:redirect url="DocenteServlet?type=miscursos" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Alumnos y notas</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1><c:out value="${curso.nombre}" /></h1>
				<p>${curso.codigo} &middot; ${data.size()} alumnos matriculados</p>
			</div>
			<%@ include file="/WEB-INF/periodo.jspf" %>
		</div>

		<c:if test="${param.guardado == 'true'}">
			<div class="alert alert-success">Notas guardadas correctamente.</div>
		</c:if>
		<c:if test="${param.guardado == 'false'}">
			<div class="alert alert-danger">No se guardó ninguna nota. Revise que estén entre 0 y 20.</div>
		</c:if>

		<div class="card shadow-sm">
			<div class="card-body">
				<form action="NotaServlet" method="post">
					<input type="hidden" name="type" value="guardar">
					<input type="hidden" name="id" value="${curso.idCurso}">
					<input type="hidden" name="periodo" value="${periodo}">

					<table class="table table-hover tabla-datos" data-simple="si" data-vacio="No hay alumnos matriculados en este periodo.">
						<thead>
							<tr>
								<th>Código</th>
								<th>Alumno</th>
								<th>Correo</th>
								<th class="sin-orden">Nota</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="item" items="${data}">
								<tr>
									<td>${item.alumno.codigo}</td>
									<td>${item.alumno.nombreCompleto}</td>
									<td>${item.alumno.correo}</td>
									<td>
										<input type="hidden" name="idMatricula" value="${item.idMatricula}">
										<input type="number" name="nota" class="form-control campo-nota" min="0" max="20" step="0.01"
											value="${item.nota}" aria-label="Nota de ${item.alumno.nombreCompleto}">
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>

					<div class="resumen">
						<a href="DocenteServlet?type=miscursos" class="btn btn-outline-secondary">Volver a mis cursos</a>
						<c:if test="${not empty data}">
							<button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Guardar notas</button>
						</c:if>
					</div>
				</form>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
