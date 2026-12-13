<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>

<%-- La portada necesita los cursos que envia InicioServlet --%>
<c:if test="${cursos == null}">
	<c:redirect url="InicioServlet" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Sistema de Cursos - Inicio</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuPublico.jspf" %>

	<main>

		<%-- Portada: los dos ingresos al sistema --%>
		<section class="portada">
			<div class="container">
				<div class="row align-items-center gy-4 gx-lg-5">
					<div class="col-lg-6">
						<h1>Aprende tecnología con cursos prácticos</h1>
						<p class="lead">Matricúlate en línea, revisa tus cursos y consulta tus notas desde un solo lugar.</p>

						<div class="row g-3 mt-1">
							<div class="col-sm-6">
								<a href="loginAlumno.jsp" class="ingreso ingreso-alumno">
									<i class="bi bi-mortarboard-fill"></i>
									<strong>Ingresar como alumno</strong>
									<span>Cursos, matrícula y notas</span>
								</a>
							</div>
							<div class="col-sm-6">
								<a href="login.jsp" class="ingreso ingreso-docente">
									<i class="bi bi-person-workspace"></i>
									<strong>Ingresar como docente</strong>
									<span>Mis cursos, alumnos y notas</span>
								</a>
							</div>
						</div>
					</div>
					<div class="col-lg-6">
						<img class="portada-foto" src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=1000&q=70" alt="Alumnos estudiando juntos con sus laptops">
					</div>
				</div>
			</div>
		</section>

		<%-- Cursos: salen de la base de datos --%>
		<section class="seccion">
			<div class="container">
				<div class="titulo-pagina">
					<div>
						<h2>Cursos disponibles</h2>
						<p>${cursos.size()} cursos para empezar hoy</p>
					</div>
					<form action="InicioServlet" method="get" class="d-flex gap-2">
						<input type="hidden" name="type" value="catalogo">
						<input type="search" name="texto" class="form-control" placeholder="¿Qué quieres aprender?" aria-label="Buscar curso">
						<button type="submit" class="btn btn-primary">Buscar</button>
					</form>
				</div>

				<div class="row g-4">
					<c:forEach var="item" items="${cursos}" end="5">
						<%@ include file="/WEB-INF/tarjetaCurso.jspf" %>
					</c:forEach>
				</div>

				<p class="text-center mt-4 mb-0">
					<a href="InicioServlet?type=catalogo" class="btn btn-outline-primary">Ver todos los cursos</a>
				</p>
			</div>
		</section>

		<section class="seccion seccion-blanca" id="pasos">
			<div class="container">
				<h2 class="text-center mb-4">Matricúlate en tres pasos</h2>
				<div class="row g-4 text-center">
					<div class="col-md-4 paso">
						<span>1</span>
						<h5>Ingresa al Aula Virtual</h5>
						<p class="text-muted">Usa tu código de alumno y tu clave.</p>
					</div>
					<div class="col-md-4 paso">
						<span>2</span>
						<h5>Elige tus cursos</h5>
						<p class="text-muted">Revisa el nivel, el docente, las vacantes y el costo.</p>
					</div>
					<div class="col-md-4 paso">
						<span>3</span>
						<h5>Confirma tu matrícula</h5>
						<p class="text-muted">El sistema genera tu boleta al instante.</p>
					</div>
				</div>
			</div>
		</section>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
