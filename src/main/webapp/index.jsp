<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Cibertec - Principal</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf"%>

	<main class="container">

		<%-- Bienvenida: todo sale de la sesion usando EL --%>
		<div class="titulo-pagina">
			<div>
				<h1>Bienvenido, ${sessionScope.usuarioLogueado.nombreCompleto}</h1>
				<p>${sessionScope.usuarioLogueado.correo} &middot; Último acceso: ${sessionScope.usuarioLogueado.ultimoAccesoTexto}</p>
			</div>
		</div>

		<div class="row g-4 mb-4">
			<div class="col-md-4">
				<div class="card h-100 shadow-sm">
					<div class="card-body d-flex flex-column align-items-start">
						<i class="bi bi-book icono-modulo"></i>
						<h5 class="card-title">Cursos</h5>
						<p class="card-text">Registrar, listar, actualizar y eliminar cursos.</p>
						<a href="CursoServlet?type=list" class="btn btn-primary mt-auto">Ir a Cursos</a>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card h-100 shadow-sm">
					<div class="card-body d-flex flex-column align-items-start">
						<i class="bi bi-people icono-modulo"></i>
						<h5 class="card-title">Docentes</h5>
						<p class="card-text">Registrar, listar, actualizar y eliminar docentes.</p>
						<a href="DocenteServlet?type=list" class="btn btn-primary mt-auto">Ir a Docentes</a>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card h-100 shadow-sm">
					<div class="card-body">
						<i class="bi bi-person-check icono-modulo"></i>
						<h5 class="card-title">Mi sesión</h5>
						<p class="card-text mb-1">Usuario: <strong>${sessionScope.usuarioLogueado.usuario}</strong></p>
						<p class="card-text mb-1">Usuarios conectados: <strong>${applicationScope.usuariosConectados}</strong></p>
						<p class="card-text mb-1">Expira tras ${(pageContext.session.maxInactiveInterval / 60).intValue()} min de inactividad</p>
						<p class="card-text text-muted small text-break mb-0">ID: ${pageContext.session.id}</p>
					</div>
				</div>
			</div>
		</div>

		<%-- Acordeon: secciones que se abren y cierran --%>
		<section class="accordion" id="noticias">

			<article class="accordion-item">
				<h2 class="accordion-header">
					<button class="accordion-button" type="button"
						data-bs-toggle="collapse" data-bs-target="#principales">
						Principales Noticias</button>
				</h2>
				<div id="principales" class="accordion-collapse collapse show">
					<div class="accordion-body">Lorem Ipsum is simply dummy text
						of the printing and typesetting industry. Lorem Ipsum has been the
						industry's standard dummy text ever since the 1500s, when an
						unknown printer took a galley of type and scrambled it to make a
						type specimen book. It has survived not only five centuries.</div>
				</div>
			</article>

			<article class="accordion-item">
				<h2 class="accordion-header">
					<button class="accordion-button" type="button"
						data-bs-toggle="collapse" data-bs-target="#ultimas">
						Últimas Noticias</button>
				</h2>
				<div id="ultimas" class="accordion-collapse collapse show">
					<div class="accordion-body">Lorem Ipsum is simply dummy text
						of the printing and typesetting industry. Lorem Ipsum has been the
						industry's standard dummy text ever since the 1500s, when an
						unknown printer took a galley of type and scrambled it to make a
						type specimen book. It has survived not only five centuries.</div>
				</div>
			</article>

		</section>
	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
