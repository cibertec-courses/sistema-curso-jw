<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.time.format.DateTimeFormatter, entidades.Docente"%>
<%
	// Datos que envia DocenteServlet
	@SuppressWarnings("unchecked")
	List<Docente> data = (List<Docente>) request.getAttribute("data");
	if (data == null) {
		response.sendRedirect("DocenteServlet?type=list");
		return;
	}
	String exito = (String) request.getAttribute("exito");
	String mensaje = (String) request.getAttribute("mensaje");

	DateTimeFormatter formatoFecha = DateTimeFormatter.ofPattern("dd/MM/yyyy");
%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Lista de Docentes</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Docentes</h1>
				<p>Registre, actualice y elimine docentes.</p>
			</div>
			<a href="DocenteServlet?type=new" class="btn btn-primary"><i class="bi bi-person-plus"></i> Nuevo docente</a>
		</div>

		<% if (exito != null) { %>
		<div class="alert alert-success"><%= exito %></div>
		<% } %>
		<% if (mensaje != null) { %>
		<div class="alert alert-danger"><%= mensaje %></div>
		<% } %>

		<div class="card shadow-sm">
			<div class="card-body">
				<table class="table table-hover tabla-datos" data-vacio="No hay docentes registrados.">
					<thead>
						<tr>
							<th>Id</th>
							<th>Nombre completo</th>
							<th>Correo</th>
							<th>Especialidad</th>
							<th>Horas</th>
							<th>Tarifa (S/)</th>
							<th>Ingreso</th>
							<th class="sin-orden">Acciones</th>
						</tr>
					</thead>
					<tbody>
						<% for (Docente d : data) { %>
						<tr>
							<td><%= d.getIdDocente() %></td>
							<td><%= d.getNombreCompleto() %></td>
							<td><%= d.getCorreo() %></td>
							<td><%= d.getEspecialidad().getNombre() %></td>
							<td><%= d.getHorasSemanales() %></td>
							<%-- data-order: ordena por el valor real y no por el texto --%>
							<td data-order="<%= d.getTarifaHora() %>"><%= String.format("%.2f", d.getTarifaHora()) %></td>
							<td data-order="<%= d.getFechaIngreso() %>"><%= d.getFechaIngreso().format(formatoFecha) %></td>
							<td class="text-nowrap">
								<a href="DocenteServlet?type=edit&id=<%= d.getIdDocente() %>" class="btn btn-sm btn-outline-primary" title="Editar"><i class="bi bi-pencil"></i></a>
								<a href="DocenteServlet?type=delete&id=<%= d.getIdDocente() %>" class="btn btn-sm btn-outline-danger" title="Eliminar"
									onclick="return confirm('¿Seguro que desea eliminar este docente?');"><i class="bi bi-trash"></i></a>
							</td>
						</tr>
						<% } %>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
