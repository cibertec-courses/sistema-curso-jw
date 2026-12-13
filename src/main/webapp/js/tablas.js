// Activa DataTables en todas las tablas que tengan la clase "tabla-datos".
// Opciones desde el JSP:
//   <table data-vacio="...">     mensaje cuando no hay registros
//   <table data-exportar="...">  agrega los botones Excel e Imprimir con ese titulo
//   <table data-simple="si">     sin paginas ni buscador (tabla dentro de un formulario)
//   <th class="sin-orden">       columna sin orden ni busqueda (botones, checks)
$(function () {
	$('.tabla-datos').each(function () {
		const simple = this.dataset.simple === 'si';
		const titulo = this.dataset.exportar;

		const botones = {
			buttons: [
				{ extend: 'excelHtml5', text: '<i class="bi bi-file-earmark-excel"></i> Excel', title: titulo, className: 'btn-success btn-sm' },
				{ extend: 'print', text: '<i class="bi bi-printer"></i> Imprimir / PDF', title: titulo, className: 'btn-secondary btn-sm' }
			]
		};

		$(this).DataTable({
			paging: !simple,
			searching: !simple,
			info: !simple,
			pageLength: 10,
			lengthMenu: [5, 10, 25, 50],
			order: [], // respeta el orden que envia el servlet
			autoWidth: false,
			layout: { topStart: titulo ? botones : 'pageLength' },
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
