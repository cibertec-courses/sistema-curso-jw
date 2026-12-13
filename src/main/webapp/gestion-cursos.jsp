<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>

<%-- Si se abre directo, sin pasar por el Servlet, no hay datos --%>
<c:if test="${data == null}">
	<c:redirect url="CursoServlet?type=list" />
</c:if>

<%-- true si el Servlet envio un curso para editar --%>
<c:set var="editando" value="${not empty curso and curso.idCurso > 0}" />

<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Gestión de Cursos</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Cursos</h1>
				<p>Cursos disponibles al <ct:fecha /></p>
			</div>
		</div>

		<c:if test="${not empty exito}">
			<div class="alert alert-success">${exito}</div>
		</c:if>
		<c:if test="${not empty mensaje}">
			<div class="alert alert-danger">${mensaje}</div>
		</c:if>

		<div class="row g-4 align-items-start">

			<div class="col-lg-4 col-xl-3">
				<div class="card shadow-sm">
					<div class="card-body">
						<h5 class="card-title mb-3">${editando ? "Actualizar curso" : "Registrar curso"}</h5>

						<form action="CursoServlet" method="post">
							<input type="hidden" name="type" value="${editando ? 'update' : 'register'}">
							<input type="hidden" name="txtId" value="${editando ? curso.idCurso : ''}">

							<div class="mb-3">
								<label for="txtCodigo" class="form-label">Código</label>
								<input class="form-control" type="text" id="txtCodigo" name="txtCodigo" maxlength="10" value="${curso.codigo}" required>
							</div>
							<div class="mb-3">
								<label for="txtNombre" class="form-label">Nombre</label>
								<input class="form-control" type="text" id="txtNombre" name="txtNombre" maxlength="100" value="${curso.nombre}" required>
							</div>
							<div class="mb-3">
								<label for="txtNivel" class="form-label">Nivel</label>
								<select class="form-select" id="txtNivel" name="txtNivel" required>
									<option value="basico" ${curso.nivel == 'basico' ? 'selected' : ''}>Básico</option>
									<option value="intermedio" ${curso.nivel == 'intermedio' ? 'selected' : ''}>Intermedio</option>
									<option value="avanzado" ${curso.nivel == 'avanzado' ? 'selected' : ''}>Avanzado</option>
								</select>
							</div>
							<div class="mb-3">
								<label for="txtDocente" class="form-label">Docente</label>
								<select class="form-select" id="txtDocente" name="txtDocente" required>
									<option value="">-- Seleccione --</option>
									<c:forEach var="d" items="${docentes}">
										<option value="${d.idDocente}" ${d.idDocente == curso.docente.idDocente ? 'selected' : ''}>${d.nombreCompleto}</option>
									</c:forEach>
								</select>
							</div>

							<div class="row">
								<div class="col-6 mb-3">
									<label for="txtVacantes" class="form-label">Vacantes</label>
									<input class="form-control" type="number" id="txtVacantes" name="txtVacantes" min="0" max="100" value="${empty curso ? 20 : curso.vacantes}" required>
								</div>
								<div class="col-6 mb-3">
									<label for="txtCosto" class="form-label">Costo (S/)</label>
									<input class="form-control" type="number" id="txtCosto" name="txtCosto" min="0" max="9999" step="0.01" value="${empty curso ? 150 : curso.costo}" required>
								</div>
							</div>

							<button type="submit" class="btn btn-primary">${editando ? "Actualizar" : "Registrar"}</button>
							<c:if test="${editando}">
								<a href="CursoServlet?type=list" class="btn btn-outline-secondary">Cancelar</a>
							</c:if>
						</form>
					</div>
				</div>
			</div>

			<div class="col-lg-8 col-xl-9">
				<div class="card shadow-sm">
					<div class="card-body">
						<table class="table table-hover tabla-datos" data-vacio="No hay cursos registrados.">
							<thead>
								<tr>
									<th>Código</th>
									<th>Nombre</th>
									<th>Nivel</th>
									<th>Docente</th>
									<th>Vacantes</th>
									<th>Costo (S/)</th>
									<th class="sin-orden">Acciones</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="item" items="${data}">
									<tr>
										<td>${item.codigo}</td>
										<td>${item.nombre}</td>
										<td><ct:nivel valor="${item.nivel}" /></td>
										<td>${item.docente.nombreCompleto}</td>
										<td>${item.vacantes}</td>
										<td><fmt:formatNumber value="${item.costo}" pattern="0.00" /></td>
										<td class="text-nowrap">
											<a href="CursoServlet?type=get&id=${item.idCurso}" class="btn btn-sm btn-outline-primary" title="Editar"><i class="bi bi-pencil"></i></a>
											<a href="CursoServlet?type=delete&id=${item.idCurso}" class="btn btn-sm btn-outline-danger" title="Eliminar"
												onclick="return confirm('¿Seguro que desea eliminar este curso?');"><i class="bi bi-trash"></i></a>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
			</div>

		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
