<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Aula Virtual - Iniciar sesión</title>
</head>
<body>

	<div class="row g-0 flex-fill">

		<div class="col-lg-6 d-none d-lg-flex acceso-foto foto-alumno">
			<h2>Tus cursos, tu matrícula y tus notas</h2>
			<p class="mb-0">Todo tu avance en un solo lugar.</p>
		</div>

		<div class="col-lg-6 d-flex align-items-center justify-content-center bg-white">
			<div class="acceso-form">

				<a href="InicioServlet" class="small"><i class="bi bi-arrow-left"></i> Volver al inicio</a>

				<h1 class="h3 mt-4 mb-1">Aula Virtual</h1>
				<p class="text-muted mb-4">Ingrese con su código de alumno</p>

				<div class="alert alert-danger ${empty mensaje ? 'd-none' : ''}">${mensaje}</div>
				<div class="alert alert-success ${empty param.salir ? 'd-none' : ''}">Sesión cerrada correctamente.</div>

				<form action="LoginAlumnoServlet" method="post">
					<input type="hidden" name="type" value="login">

					<div class="mb-3">
						<label for="txtCodigo" class="form-label">Código de alumno</label>
						<input type="text" class="form-control form-control-lg" id="txtCodigo" name="txtCodigo"
							maxlength="10" placeholder="i202610001" required autofocus value="<c:out value="${param.txtCodigo}" />">
					</div>

					<div class="mb-4">
						<label for="txtClave" class="form-label">Clave</label>
						<input type="password" class="form-control form-control-lg" id="txtClave" name="txtClave"
							maxlength="50" required>
					</div>

					<button type="submit" class="btn btn-primary btn-lg w-100">Ingresar</button>
				</form>

				<p class="text-center small mt-4 mb-0"><a href="login.jsp">¿Eres docente? Ingresa aquí</a></p>

			</div>
		</div>

	</div>

</body>
</html>
