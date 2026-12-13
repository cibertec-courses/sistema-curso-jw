<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%@ include file="/WEB-INF/cabecera.jspf" %>
<title>Aula Virtual - Mis matrículas</title>
</head>
<body>

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<div class="titulo-pagina">
			<div>
				<h1>Mis matrículas ${periodo}</h1>
				<p>Puede anular los cursos que ya no desea llevar.</p>
			</div>
			<a href="MatriculaServlet?type=list" class="btn btn-primary"><i class="bi bi-check2-square"></i> Matricularme</a>
		</div>

		<div id="mensaje"></div>

		<div class="card shadow-sm">
			<div class="card-body">
				<table id="tablaMisMatriculas" class="table table-hover tabla-datos" data-vacio="No tiene matrículas en este periodo.">
					<thead>
						<tr>
							<th>Boleta</th>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th>Docente</th>
							<th>Costo</th>
							<th class="sin-orden"></th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${data}">
							<tr>
								<td data-order="${item.idBoleta}"><a href="MatriculaServlet?type=boleta&id=${item.idBoleta}"><i class="bi bi-receipt"></i> N.° ${item.idBoleta}</a></td>
								<td>${item.curso.codigo}</td>
								<td>${item.curso.nombre}</td>
								<td><ct:nivel valor="${item.curso.nivel}" /></td>
								<td>${item.curso.docente.nombreCompleto}</td>
								<td data-order="${item.curso.costo}" class="text-nowrap">S/ <fmt:formatNumber value="${item.curso.costo}" pattern="0.00" /></td>
								<td class="text-end">
									<button type="button" class="btn btn-sm btn-outline-danger btnAnular" data-id="${item.idMatricula}"><i class="bi bi-trash"></i> Anular</button>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<%@ include file="/WEB-INF/pie.jspf" %>
	<script>
		$(function () {
			const tabla = $('#tablaMisMatriculas').DataTable(); // ya la activo tablas.js
			const mensaje = document.getElementById('mensaje');

			// El evento va en la tabla: asi funciona tambien en las demas paginas
			$('#tablaMisMatriculas').on('click', '.btnAnular', async function () {
				if (!confirm('¿Seguro que desea anular este curso?')) {
					return;
				}
				const boton = this;
				boton.disabled = true;

				const datos = new URLSearchParams();
				datos.set('type', 'anular');
				datos.set('idMatricula', boton.dataset.id);

				try {
					const respuesta = await fetch('MatriculaServlet', { method: 'POST', body: datos });
					const resultado = await respuesta.json();

					mostrar(resultado.ok ? 'success' : 'danger', resultado.mensaje);

					// Hubo commit: se quita la fila
					if (resultado.ok) {
						tabla.row(boton.closest('tr')).remove().draw(false);
					}
				} catch (error) {
					mostrar('danger', 'No se pudo leer la respuesta. Vuelva a iniciar sesión.');
				}

				boton.disabled = false;
			});

			function mostrar(color, texto) {
				mensaje.className = 'alert alert-' + color;
				mensaje.textContent = texto;
			}
		});
	</script>
</body>
</html>
