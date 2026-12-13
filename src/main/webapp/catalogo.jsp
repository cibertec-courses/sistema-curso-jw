<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>

<c:if test="${cursos == null}">
	<c:redirect url="InicioServlet?type=catalogo" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Sistema de Cursos - Catálogo</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuPublico.jspf" %>

	<main class="container py-4">

		<div class="titulo-pagina">
			<div>
				<h1>Catálogo de cursos</h1>
				<p>${cursos.size()} cursos encontrados</p>
			</div>
		</div>

		<%-- La consulta se hace en la base de datos: sp_buscar_cursos --%>
		<form action="InicioServlet" method="get" class="card card-body mb-4">
			<input type="hidden" name="type" value="catalogo">
			<div class="row g-3">
				<div class="col-md-6">
					<input type="search" name="texto" class="form-control" placeholder="Nombre o código del curso"
						aria-label="Nombre o código del curso" value="<c:out value="${param.texto}" />">
				</div>
				<div class="col-md-3">
					<select name="nivel" class="form-select" aria-label="Nivel">
						<option value="">Todos los niveles</option>
						<option value="basico" ${param.nivel == 'basico' ? 'selected' : ''}>Básico</option>
						<option value="intermedio" ${param.nivel == 'intermedio' ? 'selected' : ''}>Intermedio</option>
						<option value="avanzado" ${param.nivel == 'avanzado' ? 'selected' : ''}>Avanzado</option>
					</select>
				</div>
				<div class="col-md-3 d-flex gap-2">
					<button type="submit" class="btn btn-primary flex-fill"><i class="bi bi-search"></i> Buscar</button>
					<a href="InicioServlet?type=catalogo" class="btn btn-outline-secondary">Limpiar</a>
				</div>
			</div>
		</form>

		<c:if test="${empty cursos}">
			<div class="alert alert-info">No hay cursos con esos datos. Pruebe con otro nombre o nivel.</div>
		</c:if>

		<div class="row g-4">
			<c:forEach var="item" items="${cursos}">
				<%@ include file="/WEB-INF/tarjetaCurso.jspf" %>
			</c:forEach>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
