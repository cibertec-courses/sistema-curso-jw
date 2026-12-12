<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>

<%-- true si el Servlet envio un curso para editar --%>
<c:set var="editando" value="${not empty curso and curso.idCurso > 0}" />

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gestión de Cursos</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet"
	href="https://cdn.datatables.net/2.1.8/css/dataTables.bootstrap5.min.css">
</head>
<body class="container mt-4">

	<%@ include file="/WEB-INF/menu.jspf"%>

	<c:if test="${not empty exito}">
		<div class="alert alert-success">${exito}</div>
	</c:if>
	<c:if test="${not empty mensaje}">
		<div class="alert alert-danger">${mensaje}</div>
	</c:if>

	<div class="row">

		<div class="col-lg-4">
			<h3>${editando ? "Actualizar Curso" : "Registrar Curso"}</h3>
			<form action="CursoServlet" method="post">
				<input type="hidden" name="type"
					value="${editando ? 'update' : 'register'}"> <input
					type="hidden" name="txtId" value="${editando ? curso.idCurso : ''}">

				<div class="mb-3">
					<label class="form-label">Código</label> <input
						class="form-control" type="text" name="txtCodigo" maxlength="10"
						value="${curso.codigo}" required>
				</div>
				<div class="mb-3">
					<label class="form-label">Nombre</label> <input
						class="form-control" type="text" name="txtNombre" maxlength="100"
						value="${curso.nombre}" required>
				</div>
				<div class="mb-3">
					<label class="form-label">Nivel</label> <select class="form-select"
						name="txtNivel" required>
						<option value="basico"
							${curso.nivel == 'basico' ? 'selected' : ''}>Básico</option>
						<option value="intermedio"
							${curso.nivel == 'intermedio' ? 'selected' : ''}>Intermedio</option>
						<option value="avanzado"
							${curso.nivel == 'avanzado' ? 'selected' : ''}>Avanzado</option>
					</select>
				</div>
				<div class="mb-3">
					<label class="form-label">Docente</label> <select
						class="form-select" name="txtDocente" required>
						<option value="">-- Seleccione --</option>
						<c:forEach var="d" items="${docentes}">
							<option value="${d.idDocente}"
								${d.idDocente == curso.docente.idDocente ? 'selected' : ''}>${d.nombreCompleto}</option>
						</c:forEach>
					</select>
				</div>

				<button type="submit" class="btn btn-primary">${editando ? "Actualizar" : "Registrar"}</button>
				<a href="CursoServlet?type=list" class="btn btn-warning">${editando ? "Cancelar" : "Listar"}</a>
			</form>
		</div>

		<div class="col-lg-8">
			<h3>
				Cursos Disponibles <small class="text-muted fs-6">al <ct:fecha /></small>
			</h3>
			<table id="tablaCursos" class="table table-hover align-middle">
				<thead>
					<tr>
						<th>Id</th>
						<th>Código</th>
						<th>Nombre</th>
						<th>Nivel</th>
						<th>Docente</th>
						<th>Acciones</th>
					</tr>
				</thead>
				<tbody>
					<c:choose>
						<c:when test="${data == null}">
							<tr>
								<td colspan="6" class="text-danger">Abre esta página desde
									el Servlet: <a href="CursoServlet?type=list">CursoServlet?type=list</a>
								</td>
							</tr>
						</c:when>
						<c:when test="${empty data}">
							<tr>
								<td colspan="6" class="text-muted">No hay cursos
									registrados</td>
							</tr>
						</c:when>
						<c:otherwise>
							<c:forEach var="item" items="${data}">
								<tr>
									<td>${item.idCurso}</td>
									<td>${item.codigo}</td>
									<td>${item.nombre}</td>
									<td><ct:nivel valor="${item.nivel}" /></td>
									<td>${item.docente.nombreCompleto}</td>
									<td class="text-nowrap"><a
										href="CursoServlet?type=get&id=${item.idCurso}"
										class="btn btn-sm btn-outline-warning" title="Editar"> <i
											class="bi bi-pencil"></i>
									</a> <a href="CursoServlet?type=delete&id=${item.idCurso}"
										class="btn btn-sm btn-outline-danger" title="Eliminar"
										onclick="return confirm('¿Seguro que desea eliminar este curso?');">
											<i class="bi bi-trash"></i>
									</a></td>
								</tr>
							</c:forEach>
						</c:otherwise>
					</c:choose>
				</tbody>
			</table>
		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
	<script src="https://cdn.datatables.net/2.1.8/js/dataTables.min.js"></script>
	<script
		src="https://cdn.datatables.net/2.1.8/js/dataTables.bootstrap5.min.js"></script>

	<%-- Solo se activa si hay cursos: las filas de aviso con colspan no son compatibles con DataTables --%>
	<c:if test="${not empty data}">
		<script>
			$(function() {
				$('#tablaCursos')
						.DataTable(
								{
									pageLength : 10,
									lengthMenu : [ 5, 10, 25, 50, 60 ],
									order : [ [ 2, 'asc' ] ],
									columnDefs : [ {
										targets : -1,
										orderable : false,
										searchable : false
									} ],
									language : {
										url : 'https://cdn.datatables.net/plug-ins/2.1.8/i18n/es-ES.json'
									}
								});
			});
		</script>
	</c:if>
</body>
</html>
