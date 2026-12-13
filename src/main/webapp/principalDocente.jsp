<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<%
	// Los cursos los envia DocenteServlet?type=miscursos
	if (request.getAttribute("cursos") == null) {
		response.sendRedirect("DocenteServlet?type=miscursos");
		return;
	}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Cibertec - Mis cursos</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Bienvenido, ${sessionScope.usuarioLogueado.nombreCompleto}</h1>
				<p>${sessionScope.usuarioLogueado.correo} &middot; Último acceso: ${sessionScope.usuarioLogueado.ultimoAccesoTexto}</p>
			</div>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">
				<h5 class="card-title mb-3">Mis cursos</h5>
				<table class="table table-hover tabla-datos" data-vacio="No tiene cursos asignados.">
					<thead>
						<tr>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th class="sin-orden"></th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${cursos}">
							<tr>
								<td>${item.codigo}</td>
								<td>${item.nombre}</td>
								<td><ct:nivel valor="${item.nivel}" /></td>
								<td class="text-end"><a href="NotaServlet?id=${item.idCurso}" class="btn btn-sm btn-outline-primary"><i class="bi bi-people"></i> Alumnos y notas</a></td>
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
