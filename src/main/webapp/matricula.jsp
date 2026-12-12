<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ct" uri="/WEB-INF/etiquetas.tld"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Aula Virtual - Matrícula</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

	<%@ include file="/WEB-INF/menuAlumno.jspf" %>

	<main class="container">

		<%-- Hubo commit: el servlet redirige con el numero de boleta --%>
		<c:if test="${not empty param.boleta}">
			<div class="alert alert-success">
				<i class="bi bi-check-circle"></i> Matrícula registrada. Boleta N.° <strong><c:out value="${param.boleta}" /></strong>.
				<a href="principalAlumno.jsp" class="alert-link">Ver mis cursos</a>
			</div>
		</c:if>


		<c:if test="${not empty error}">
			<div class="alert alert-danger"><i class="bi bi-x-circle"></i> ${error}</div>
		</c:if>


		<div id="mensaje"></div>

		<div class="card shadow-sm">
			<div class="card-body">
				<h4 class="card-title mb-3">Matrícula ${periodo}</h4>

				<form id="frmMatricula" action="MatriculaServlet" method="post">
					<input type="hidden" name="type" value="registrar">

					<table class="table table-striped table-hover align-middle">
						<thead class="table-dark">
							<tr>
								<th></th>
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
									<td><input class="form-check-input" type="checkbox" name="chkCurso" value="${item.idCurso}"></td>
									<td>${item.codigo}</td>
									<td>${item.nombre}</td>
									<td><ct:nivel valor="${item.nivel}" /></td>
									<td>${item.docente.nombreCompleto}</td>
									<td><span class="badge ${item.vacantes > 0 ? 'text-bg-success' : 'text-bg-danger'}">${item.vacantes}</span></td>
									<td>S/ <fmt:formatNumber value="${item.costo}" pattern="0.00" /></td>
								</tr>
							</c:forEach>
							<c:if test="${empty data}">
								<tr>
									<td colspan="7" class="text-center text-muted">No hay cursos disponibles para matricularse.</td>
								</tr>
							</c:if>
						</tbody>
					</table>

					<button type="submit" id="btnMatricular" class="btn btn-primary"><i class="bi bi-check2-square"></i> Matricularme</button>
					<a href="principalAlumno.jsp" class="btn btn-outline-secondary">Volver</a>
				</form>
			</div>
		</div>

	</main>

	<footer class="text-center text-muted small mt-5 mb-3">Cibertec - Lenguaje de Programación I</footer>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

		<script>
            const formulario = document.getElementById('frmMatricula');
            const boton = document.getElementById('btnMatricular');
            const mensaje = document.getElementById('mensaje');

            formulario.addEventListener('submit', async function (evento) {
                evento.preventDefault();
                boton.disabled = true;

                const datos = new URLSearchParams(new FormData(formulario));
                datos.set('type', 'ajax');
                console.log('Enviando:', datos.toString());

                try {
                    const respuesta = await fetch('MatriculaServlet', { method: 'POST', body: datos });
                    const resultado = await respuesta.json();
                    console.log('Respuesta:', resultado);

                    mostrar(resultado.ok ? 'success' : 'danger', resultado.mensaje);

                    if (resultado.ok) {
                        formulario.querySelectorAll('input[name="chkCurso"]:checked')
                            .forEach(check => check.closest('tr').remove());
                    }
                } catch (error) {
                    mostrar('danger', 'No se pudo leer la respuesta. Revise sus cursos o vuelva a iniciar sesión.');
                }

                boton.disabled = false;
            });

            function mostrar(color, texto) {
                mensaje.className = 'alert alert-' + color;
                mensaje.textContent = texto;
            }
        </script>


</body>
</html>