<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Aula Virtual - Mis matrículas</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<div id="mensaje"></div>

		<div class="card shadow-sm">
			<div class="card-body">
				<h4 class="card-title mb-3">Mis matrículas ${periodo}</h4>

				<table class="table table-striped table-hover align-middle">
					<thead class="table-dark">
						<tr>
							<th>Boleta</th>
							<th>Código</th>
							<th>Curso</th>
							<th>Nivel</th>
							<th>Docente</th>
							<th>Costo</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="item" items="${data}">
							<tr>
								<td>${item.idBoleta}</td>
								<td>${item.curso.codigo}</td>
								<td>${item.curso.nombre}</td>
								<td><ct:nivel valor="${item.curso.nivel}" /></td>
								<td>${item.curso.docente.nombreCompleto}</td>
								<td>S/ <fmt:formatNumber value="${item.curso.costo}" pattern="0.00" /></td>
								<td>
									<button type="button" class="btn btn-sm btn-outline-danger btnAnular" data-id="${item.idMatricula}">
										<i class="bi bi-trash"></i> Anular
									</button>
								</td>
							</tr>
						</c:forEach>
						<c:if test="${empty data}">
							<tr>
								<td colspan="7" class="text-center text-muted">No tiene matrículas en este periodo.</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>

	</main>

	<footer class="text-center text-muted small mt-5 mb-3">Cibertec - Lenguaje de Programación I</footer>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		const mensaje = document.getElementById('mensaje');

		document.querySelectorAll('.btnAnular').forEach(boton => {
			boton.addEventListener('click', () => anular(boton));
		});

		async function anular(boton) {
			if (!confirm('¿Seguro que desea anular este curso?')) {
				return;
			}
			boton.disabled = true;

			const datos = new URLSearchParams();
			datos.set('type', 'anular');
			datos.set('idMatricula', boton.dataset.id);

			try {
				const respuesta = await fetch('MatriculaServlet', { method: 'POST', body: datos });
				const resultado = await respuesta.json();

				mostrar(resultado.ok ? 'success' : 'danger', resultado.mensaje);

				if (resultado.ok) {
					boton.closest('tr').remove();
				}
			} catch (error) {
				mostrar('danger', 'No se pudo leer la respuesta. Vuelva a iniciar sesión.');
			}

			boton.disabled = false;
		}

		function mostrar(color, texto) {
			mensaje.className = 'alert alert-' + color;
			mensaje.textContent = texto;
		}
	</script>
</body>
</html>