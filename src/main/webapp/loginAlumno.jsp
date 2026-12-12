<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Aula Virtual - Iniciar sesión</title>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center align-items-center vh-100">
			<div class="col-sm-8 col-md-6 col-lg-4">
				<div class="card shadow-sm acceso">
					<div class="card-body p-4">

						<div class="text-center mb-4">
							<i class="bi bi-mortarboard icono-modulo"></i>
							<h4 class="card-title mb-0">Aula Virtual</h4>
							<p class="text-muted mb-0">Ingrese con su código de alumno</p>
						</div>

						<div class="alert alert-danger ${empty mensaje ? 'd-none' : ''}">${mensaje}</div>
						<div class="alert alert-success ${empty param.salir ? 'd-none' : ''}">Sesión cerrada correctamente.</div>

						<form action="LoginAlumnoServlet" method="post">
							<input type="hidden" name="type" value="login">

							<div class="mb-3">
								<label for="txtCodigo" class="form-label">Código de alumno</label>
								<input type="text" class="form-control" id="txtCodigo" name="txtCodigo"
									maxlength="10" placeholder="i202610001" required autofocus value="${param.txtCodigo}">
							</div>

							<div class="mb-3">
								<label for="txtClave" class="form-label">Clave</label>
								<input type="password" class="form-control" id="txtClave" name="txtClave"
									maxlength="50" required>
							</div>

							<button type="submit" class="btn btn-primary w-100">Ingresar</button>
						</form>

						<p class="text-center small mt-3 mb-0">
							<a href="login.jsp">Acceso del personal</a>
						</p>

					</div>
				</div>
				<p class="text-center text-muted small mt-3">Cibertec - Lenguaje de Programación I</p>
			</div>
		</div>
	</div>

</body>
</html>
