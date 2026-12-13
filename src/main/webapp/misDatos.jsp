<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Mis datos</title>
</head>

<body>

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main class="container">

	<div class="row justify-content-center">
		<div class="col-lg-6">
			<div class="card shadow-sm">
				<div class="card-body p-4">

					<h4 class="card-title mb-3">Mis datos</h4>

					<div class="alert alert-success ${empty exito ? 'd-none' : ''}">${exito}</div>
					<div class="alert alert-danger ${empty mensaje ? 'd-none' : ''}">${mensaje}</div>

					<form action="UsuarioServlet" method="post">
						<input type="hidden" name="type" value="actualizar">

						<div class="row">
							<div class="col-md-6 mb-3">
								<label class="form-label">Usuario</label>
								<input type="text" class="form-control" value="${sessionScope.usuarioLogueado.usuario}" disabled>
							</div>
							<div class="col-md-6 mb-3">
								<label class="form-label">Rol</label>
								<input type="text" class="form-control" value="${sessionScope.usuarioLogueado.rol.nombre}" disabled>
							</div>
						</div>

						<div class="mb-3">
							<label for="txtNombres" class="form-label">Nombres</label>
							<input type="text" class="form-control" id="txtNombres" name="txtNombres" maxlength="50" required
								value="${empty param.txtNombres ? sessionScope.usuarioLogueado.nombres : param.txtNombres}">
						</div>

						<div class="mb-3">
							<label for="txtApellidos" class="form-label">Apellidos</label>
							<input type="text" class="form-control" id="txtApellidos" name="txtApellidos" maxlength="50" required
								value="${empty param.txtApellidos ? sessionScope.usuarioLogueado.apellidos : param.txtApellidos}">
						</div>

						<div class="mb-3">
							<label for="txtCorreo" class="form-label">Correo</label>
							<input type="email" class="form-control" id="txtCorreo" name="txtCorreo" maxlength="80" required
								value="${empty param.txtCorreo ? sessionScope.usuarioLogueado.correo : param.txtCorreo}">
						</div>

						<p class="text-muted small">Último acceso: ${sessionScope.usuarioLogueado.ultimoAccesoTexto}</p>

						<button type="submit" class="btn btn-primary">Guardar cambios</button>
						<a href="<%= menuPrincipal %>" class="btn btn-outline-secondary">Volver</a>
					</form>

				</div>
			</div>
		</div>
	</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
