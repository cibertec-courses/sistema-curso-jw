<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${data == null}">
	<c:redirect url="AlumnoServlet?type=list" />
</c:if>

<%-- true si el Servlet envio un alumno para editar --%>
<c:set var="editando" value="${not empty alumno and alumno.idAlumno > 0}" />
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Gestión de Alumnos</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Alumnos</h1>
				<p>Registre alumnos, actualice sus datos o desactive su acceso.</p>
			</div>
		</div>

		<c:if test="${not empty exito}">
			<div class="alert alert-success"><c:out value="${exito}" /></div>
		</c:if>
		<c:if test="${not empty mensaje}">
			<div class="alert alert-danger"><c:out value="${mensaje}" /></div>
		</c:if>

		<div class="row g-4 align-items-start">

			<div class="col-lg-4">
				<div class="card shadow-sm">
					<div class="card-body">
						<h5 class="card-title mb-3">${editando ? "Actualizar alumno" : "Registrar alumno"}</h5>

						<form action="AlumnoServlet" method="post">
							<input type="hidden" name="type" value="${editando ? 'update' : 'register'}">
							<input type="hidden" name="txtId" value="${editando ? alumno.idAlumno : ''}">

							<div class="mb-3">
								<label for="txtCodigo" class="form-label">Código</label>
								<input class="form-control" type="text" id="txtCodigo" name="txtCodigo" maxlength="10"
									placeholder="i202610009" value="<c:out value="${alumno.codigo}" />" required>
								<c:if test="${not editando}">
									<div class="form-text">La clave inicial será el mismo código.</div>
								</c:if>
							</div>
							<div class="mb-3">
								<label for="txtNombres" class="form-label">Nombres</label>
								<input class="form-control" type="text" id="txtNombres" name="txtNombres" maxlength="50" value="<c:out value="${alumno.nombres}" />" required>
							</div>
							<div class="mb-3">
								<label for="txtApellidos" class="form-label">Apellidos</label>
								<input class="form-control" type="text" id="txtApellidos" name="txtApellidos" maxlength="50" value="<c:out value="${alumno.apellidos}" />" required>
							</div>
							<div class="mb-3">
								<label for="txtCorreo" class="form-label">Correo</label>
								<input class="form-control" type="email" id="txtCorreo" name="txtCorreo" maxlength="80"
									placeholder="i202610009@cibertec.edu.pe" value="<c:out value="${alumno.correo}" />" required>
							</div>
							<div class="row">
								<div class="col-8 mb-3">
									<label for="txtCarrera" class="form-label">Carrera</label>
									<select class="form-select" id="txtCarrera" name="txtCarrera" required>
										<option value="">-- Seleccione --</option>
										<c:forEach var="ca" items="${carreras}">
											<option value="${ca.idCarrera}" ${ca.idCarrera == alumno.carrera.idCarrera ? 'selected' : ''}>${ca.nombre}</option>
										</c:forEach>
									</select>
								</div>
								<div class="col-4 mb-3">
									<label for="txtCiclo" class="form-label">Ciclo</label>
									<input class="form-control" type="number" id="txtCiclo" name="txtCiclo" min="1" max="6" value="${empty alumno ? 1 : alumno.ciclo}" required>
								</div>
							</div>

							<button type="submit" class="btn btn-primary">${editando ? "Actualizar" : "Registrar"}</button>
							<c:if test="${editando}">
								<a href="AlumnoServlet?type=list" class="btn btn-outline-secondary">Cancelar</a>
							</c:if>
						</form>
					</div>
				</div>
			</div>

			<div class="col-lg-8">
				<div class="card shadow-sm">
					<div class="card-body">
						<table class="table table-hover tabla-datos" data-vacio="No hay alumnos registrados.">
							<thead>
								<tr>
									<th>Código</th>
									<th>Alumno</th>
									<th>Carrera</th>
									<th>Ciclo</th>
									<th>Estado</th>
									<th class="sin-orden">Acciones</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="item" items="${data}">
									<tr>
										<td>${item.codigo}</td>
										<td>${item.nombreCompleto}</td>
										<td>${item.carrera.nombre}</td>
										<td>${item.ciclo}</td>
										<td><span class="badge ${item.activo ? 'text-bg-success' : 'text-bg-secondary'}">${item.activo ? 'Activo' : 'Inactivo'}</span></td>
										<td class="text-nowrap">
											<a href="AlumnoServlet?type=get&id=${item.idAlumno}" class="btn btn-sm btn-outline-primary" title="Editar"><i class="bi bi-pencil"></i></a>
											<a href="AlumnoServlet?type=estado&id=${item.idAlumno}" class="btn btn-sm ${item.activo ? 'btn-outline-danger' : 'btn-outline-success'}"
												title="${item.activo ? 'Desactivar' : 'Activar'}"
												onclick="return confirm('¿Seguro que desea cambiar el estado de este alumno?');"><i class="bi ${item.activo ? 'bi-person-x' : 'bi-person-check'}"></i></a>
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
