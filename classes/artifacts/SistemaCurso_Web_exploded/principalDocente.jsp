<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, entidades.Curso"%>
<%
	// Lo llena DocenteServlet?type=miscursos
	List<Curso> cursos = (List<Curso>) request.getAttribute("cursos");
	if (cursos == null) {
		response.sendRedirect("DocenteServlet?type=miscursos");
		return;
	}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Cibertec - Mis cursos</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main>

		<div class="alert alert-primary">
			<h4 class="alert-heading">Bienvenido, ${sessionScope.usuarioLogueado.nombreCompleto}</h4>
			<p class="mb-0">
				Rol: <strong>${sessionScope.usuarioLogueado.rol.nombre}</strong>
				&nbsp;|&nbsp; Correo: ${sessionScope.usuarioLogueado.correo}
				&nbsp;|&nbsp; Último acceso: ${sessionScope.usuarioLogueado.ultimoAccesoTexto}
			</p>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">
				<h5 class="card-title">Mis cursos</h5>
				<table class="table table-striped table-hover align-middle mb-0">
					<thead class="table-dark">
						<tr>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
						</tr>
					</thead>
					<tbody>
					<% if (cursos.isEmpty()) { %>
						<tr>
							<td colspan="3" class="text-center text-muted">No tiene cursos asignados.</td>
						</tr>
					<% } else { %>
						<% for (Curso c : cursos) { %>
						<tr>
							<td><%= c.getCodigo() %></td>
							<td><%= c.getNombre() %></td>
							<td><%= c.getNivel() %></td>
						</tr>
						<% } %>
					<% } %>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
