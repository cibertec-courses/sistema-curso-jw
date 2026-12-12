// Activa DataTables en todas las tablas que tengan la clase "tabla-datos".
// Opciones desde el JSP:
//   <table data-vacio="...">   mensaje cuando no hay registros
//   <th class="sin-orden">     columna sin orden ni busqueda (botones, checks)
$(function () {
	$('.tabla-datos').each(function () {
		$(this).DataTable({
			pageLength: 10,
			lengthMenu: [5, 10, 25, 50],
			order: [], // respeta el orden que envia el servlet
			autoWidth: false,
			columnDefs: [
				{ targets: 'sin-orden', orderable: false, searchable: false }
			],
			language: {
				search: 'Buscar:',
				lengthMenu: 'Mostrar _MENU_ registros',
				info: 'Mostrando _START_ a _END_ de _TOTAL_ registros',
				infoEmpty: 'Sin registros',
				infoFiltered: '(de _MAX_ en total)',
				zeroRecords: 'No se encontraron resultados',
				emptyTable: this.dataset.vacio || 'No hay registros'
			}
		});
	});
});
