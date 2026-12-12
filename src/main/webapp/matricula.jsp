<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Aula Virtual - Matrícula</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Matrícula ${periodo}</h1>
				<p>Marque los cursos que desea llevar y confirme su matrícula.</p>
			</div>
			<a href="MatriculaServlet?type=misMatriculas" class="btn btn-outline-secondary"><i class="bi bi-receipt"></i> Mis matrículas</a>
		</div>

		<c:if test="${not empty param.boleta}">
			<div class="alert alert-success">Matrícula registrada. Boleta N.° <strong><c:out value="${param.boleta}" /></strong></div>
		</c:if>
		<c:if test="${not empty error}">
			<div class="alert alert-danger">${error}</div>
		</c:if>

		<%-- Aqui escribe JavaScript la respuesta de Ajax --%>
		<div id="mensaje"></div>

		<div class="card shadow-sm">
			<div class="card-body">
				<form id="frmMatricula" action="MatriculaServlet" method="post">
					<input type="hidden" name="type" value="registrar">

					<table id="tablaMatricula" class="table table-hover tabla-datos" data-vacio="No hay cursos disponibles para matricularse.">
						<thead>
							<tr>
								<th class="sin-orden"></th>
								<th>Código</th>
								<th>Curso</th>
								<th>Nivel</th>
								<th>Docente</th>
								<th>Vacantes</th>
								<th>Costo</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="item" items="${data}">
								<tr>
									<td><input class="form-check-input" type="checkbox" name="chkCurso" value="${item.idCurso}" data-costo="${item.costo}" aria-label="Elegir ${item.nombre}"></td>
									<td>${item.codigo}</td>
									<td>${item.nombre}</td>
									<td><ct:nivel valor="${item.nivel}" /></td>
									<td>${item.docente.nombreCompleto}</td>
									<td data-order="${item.vacantes}"><span class="badge ${item.vacantes > 0 ? 'text-bg-success' : 'text-bg-danger'}">${item.vacantes}</span></td>
									<td data-order="${item.costo}" class="text-nowrap">S/ <fmt:formatNumber value="${item.costo}" pattern="0.00" /></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>

					<div class="resumen">
						<span><strong id="cantidad">0</strong> cursos elegidos &middot; Total: <strong>S/ <span id="total">0.00</span></strong></span>
						<button type="submit" id="btnMatricular" class="btn btn-primary"><i class="bi bi-check2-square"></i> Matricularme</button>
					</div>
				</form>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
	<script>
		$(function () {
			const tabla = $('#tablaMatricula').DataTable(); // ya la activo tablas.js
			const boton = document.getElementById('btnMatricular');
			const mensaje = document.getElementById('mensaje');

			// DataTables solo deja en la pagina las filas visibles.
			// Con tabla.$() se leen los marcados de TODAS las paginas.
			function marcados() {
				return tabla.$('input[name="chkCurso"]:checked');
			}

			function actualizarResumen() {
				let total = 0;
				marcados().each(function () {
					total += Number(this.dataset.costo);
				});
				$('#cantidad').text(marcados().length);
				$('#total').text(total.toFixed(2));
			}

			$('#tablaMatricula').on('change', 'input[name="chkCurso"]', actualizarResumen);

			$('#frmMatricula').on('submit', async function (evento) {
				evento.preventDefault();
				boton.disabled = true;

				const datos = new URLSearchParams();
				datos.append('type', 'ajax');
				marcados().each(function () {
					datos.append('chkCurso', this.value);
				});

				try {
					const respuesta = await fetch('MatriculaServlet', { method: 'POST', body: datos });
					const resultado = await respuesta.json();

					mostrar(resultado.ok ? 'success' : 'danger', resultado.mensaje);

					// Hubo commit: se quitan los cursos matriculados
					if (resultado.ok) {
						tabla.rows(marcados().closest('tr')).remove().draw(false);
						actualizarResumen();
					}
				} catch (error) {
					mostrar('danger', 'No se pudo leer la respuesta. Revise sus cursos o vuelva a iniciar sesión.');
				}

				boton.disabled = false;
			});

			function mostrar(color, texto) {
				mensaje.className = 'alert alert-' + color;
				mensaje.textContent = texto;
				mensaje.scrollIntoView({ block: 'center' });
			}

			// El navegador puede recordar los cursos marcados al recargar
			actualizarResumen();
		});
	</script>
</body>
</html>
