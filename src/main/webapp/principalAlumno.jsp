<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<%
	// Sin alumno en sesion no se puede entrar: vuelve al login del Aula Virtual
	if (utils.SesionProject.getAlumno(request) == null) {
		response.sendRedirect("loginAlumno.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Aula Virtual - Mis cursos</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Hola, ${sessionScope.alumnoLogueado.nombreCompleto}</h1>
				<p>Último acceso: ${sessionScope.alumnoLogueado.ultimoAccesoTexto}</p>
			</div>
			<a href="MatriculaServlet?type=list" class="btn btn-primary"><i class="bi bi-check2-square"></i> Matricularme</a>
		</div>

		<%-- Datos del alumno en sesion --%>
		<div class="card shadow-sm mb-4">
			<div class="card-body">
				<div class="row g-3">
					<div class="col-6 col-lg-3 dato">
						<small>Código</small>
						<strong>${sessionScope.alumnoLogueado.codigo}</strong>
					</div>
					<div class="col-6 col-lg-3 dato">
						<small>Carrera</small>
						<strong>${sessionScope.alumnoLogueado.carrera.nombre}</strong>
					</div>
					<div class="col-6 col-lg-2 dato">
						<small>Ciclo</small>
						<strong>${sessionScope.alumnoLogueado.ciclo}</strong>
					</div>
					<div class="col-12 col-lg-4 dato">
						<small>Correo</small>
						<strong>${sessionScope.alumnoLogueado.correo}</strong>
					</div>
				</div>
			</div>
		</div>

		<%-- Cursos matriculados del alumno en sesion --%>
		<div class="card shadow-sm">
			<div class="card-body">
				<h5 class="card-title mb-3">Mis cursos matriculados</h5>
				<table class="table table-hover tabla-datos" data-vacio="No tiene cursos matriculados.">
					<thead>
						<tr>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th>Docente</th>
							<th>Periodo</th>
							<th>Nota</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${sessionScope.cursosAlumno}">
							<tr>
								<td>${item.curso.codigo}</td>
								<td>${item.curso.nombre}</td>
								<td><ct:nivel valor="${item.curso.nivel}" /></td>
								<td>${item.curso.docente.nombreCompleto}</td>
								<td>${item.periodo}</td>
								<td data-order="${item.nota}">
									<c:choose>
										<c:when test="${item.nota == null}"><span class="text-muted">Pendiente</span></c:when>
										<c:otherwise><strong class="${item.nota >= 13 ? 'text-success' : 'text-danger'}"><fmt:formatNumber value="${item.nota}" pattern="0.##" /></strong></c:otherwise>
									</c:choose>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
