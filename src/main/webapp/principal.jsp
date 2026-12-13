<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:if test="${resumen == null}">
	<c:redirect url="ReporteServlet?type=panel" />
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Sistema de Cursos - Principal</title>
</head>
<body>

	<%@ include file="/WEB-INF/menu.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Hola, ${sessionScope.usuarioLogueado.nombres}</h1>
				<p>Último acceso: ${sessionScope.usuarioLogueado.ultimoAccesoTexto} &middot; Usuarios conectados: ${applicationScope.usuariosConectados}</p>
			</div>
			<%@ include file="/WEB-INF/periodo.jspf" %>
		</div>

		<%-- Totales --%>
		<div class="row g-3 mb-4">
			<div class="col-6 col-lg-3">
				<a href="AlumnoServlet?type=list" class="card indicador">
					<i class="bi bi-people"></i>
					<div><small>Alumnos activos</small><strong>${resumen.alumnos}</strong></div>
				</a>
			</div>
			<div class="col-6 col-lg-3">
				<a href="CursoServlet?type=list" class="card indicador">
					<i class="bi bi-book"></i>
					<div><small>Cursos</small><strong>${resumen.cursos}</strong></div>
				</a>
			</div>
			<div class="col-6 col-lg-3">
				<a href="ReporteServlet?type=cursos&periodo=${periodo}" class="card indicador">
					<i class="bi bi-check2-square"></i>
					<div><small>Matrículas ${periodo}</small><strong>${resumen.matriculas}</strong></div>
				</a>
			</div>
			<div class="col-6 col-lg-3">
				<a href="ReporteServlet?type=ingresos&periodo=${periodo}" class="card indicador">
					<i class="bi bi-cash-stack"></i>
					<div><small>Ingresos ${periodo}</small><strong>S/ <fmt:formatNumber value="${resumen.ingresos}" pattern="#,##0" /></strong></div>
				</a>
			</div>
		</div>

		<div class="row g-4">

			<%-- Vienen ordenados de mayor a menor: el primero es el 100% de la barra --%>
			<div class="col-lg-6">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<h5 class="card-title mb-3">Cursos con más matrículas</h5>
						<c:if test="${empty cursos}"><p class="text-muted">No hay matrículas en este periodo.</p></c:if>
						<c:forEach var="item" items="${cursos}" end="4">
							<div class="mb-3">
								<div class="d-flex justify-content-between small mb-1">
									<span><c:out value="${item.curso.nombre}" /></span>
									<strong>${item.alumnos}</strong>
								</div>
								<div class="progress">
									<div class="progress-bar" style="width: ${item.alumnos * 100 / cursos[0].alumnos}%"></div>
								</div>
							</div>
						</c:forEach>
						<a href="ReporteServlet?type=cursos&periodo=${periodo}" class="small">Ver reporte completo</a>
					</div>
				</div>
			</div>

			<div class="col-lg-6">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<h5 class="card-title mb-3">Últimas boletas</h5>
						<c:if test="${empty boletas}"><p class="text-muted">No hay boletas en este periodo.</p></c:if>
						<ul class="list-group list-group-flush mb-3">
							<c:forEach var="item" items="${boletas}" end="4">
								<li class="list-group-item d-flex justify-content-between px-0">
									<span>${item.alumno.nombreCompleto}<br><small class="text-muted">Boleta N.° ${item.idBoleta} &middot; ${item.fechaTexto}</small></span>
									<strong>S/ <fmt:formatNumber value="${item.total}" pattern="0.00" /></strong>
								</li>
							</c:forEach>
						</ul>
						<a href="ReporteServlet?type=ingresos&periodo=${periodo}" class="small">Ver reporte completo</a>
					</div>
				</div>
			</div>

		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
</body>
</html>
