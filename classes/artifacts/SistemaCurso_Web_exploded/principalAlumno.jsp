<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, entidades.Matricula, utils.Constantes, utils.SesionProject"%>
<%
	// Sin alumno en sesion no se puede entrar: vuelve al login del Aula Virtual
	if (SesionProject.getAlumno(request) == null) {
		response.sendRedirect("loginAlumno.jsp");
		return;
	}
	List<Matricula> cursos = (List<Matricula>) session.getAttribute(Constantes.SESION_CURSOS_ALUMNO);
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Aula Virtual - Principal</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<%-- Datos del alumno en sesion --%>
		<div class="card shadow-sm mb-4">
			<div class="card-body">
				<h4 class="card-title mb-3">Bienvenido(a), ${sessionScope.alumnoLogueado.nombreCompleto}</h4>
				<div class="row g-3">
					<div class="col-md-4">
						<small class="text-muted d-block">Código</small>
						<strong>${sessionScope.alumnoLogueado.codigo}</strong>
					</div>
					<div class="col-md-4">
						<small class="text-muted d-block">Carrera</small>
						<strong>${sessionScope.alumnoLogueado.carrera.nombre}</strong>
					</div>
					<div class="col-md-4">
						<small class="text-muted d-block">Ciclo</small>
						<strong>${sessionScope.alumnoLogueado.ciclo}</strong>
					</div>
					<div class="col-md-4">
						<small class="text-muted d-block">Correo</small>
						<strong>${sessionScope.alumnoLogueado.correo}</strong>
					</div>
					<div class="col-md-4">
						<small class="text-muted d-block">Último acceso</small>
						<strong>${sessionScope.alumnoLogueado.ultimoAccesoTexto}</strong>
					</div>
				</div>
			</div>
		</div>

		<%-- Cursos matriculados del alumno en sesion --%>
		<div class="card shadow-sm">
			<div class="card-body">
				<h5 class="card-title">Mis cursos matriculados</h5>
				<table class="table table-striped table-hover align-middle mb-0">
					<thead class="table-dark">
						<tr>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th>Docente</th>
							<th>Periodo</th>
						</tr>
					</thead>
					<tbody>
					<% if (cursos == null || cursos.isEmpty()) { %>
						<tr>
							<td colspan="5" class="text-center text-muted">No tiene cursos matriculados.</td>
						</tr>
					<% } else { %>
						<% for (Matricula m : cursos) { %>
						<tr>
							<td><%= m.getCurso().getCodigo() %></td>
							<td><%= m.getCurso().getNombre() %></td>
							<td><%= m.getCurso().getNivel() %></td>
							<td><%= m.getCurso().getDocente().getNombreCompleto() %></td>
							<td><%= m.getPeriodo() %></td>
						</tr>
						<% } %>
					<% } %>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<footer class="text-center text-muted small mt-5 mb-3">Cibertec - Lenguaje de Programación I</footer>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
