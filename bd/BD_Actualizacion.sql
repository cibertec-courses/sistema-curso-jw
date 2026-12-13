-- Actualiza una BD_SistemaCurso que ya existe, sin borrar sus datos.
-- Ejecutar una sola vez. Quien instala desde cero usa BD_SistemaCurso.sql

USE BD_SistemaCurso;

ALTER TABLE TB_Matricula
    ADD COLUMN nota DECIMAL(4,2) NULL,
    ADD CONSTRAINT ck_matricula_nota CHECK (nota BETWEEN 0 AND 20);

-- Una boleta por alumno para las matriculas que se cargaron sin boleta
INSERT INTO TB_Boleta (idAlumno, periodo, fecha, total)
SELECT m.idAlumno, m.periodo, MIN(m.fechaMatricula), SUM(c.costo)
FROM TB_Matricula m
    INNER JOIN TB_Curso c ON m.idCurso = c.idCurso
WHERE m.idBoleta IS NULL
GROUP BY m.idAlumno, m.periodo;

UPDATE TB_Matricula m
    INNER JOIN TB_Boleta b ON m.idAlumno = b.idAlumno AND m.periodo = b.periodo
SET m.idBoleta = b.idBoleta
WHERE m.idBoleta IS NULL;

-- Notas de ejemplo. El curso 20 queda sin notas para registrarlas desde la web (psalazar)
UPDATE TB_Matricula
SET nota = 11 + MOD(idMatricula, 9)
WHERE periodo = '2026-II' AND idCurso <> 20;

DROP PROCEDURE IF EXISTS sp_listar_cursos;
DROP PROCEDURE IF EXISTS sp_obtener_curso;
DROP PROCEDURE IF EXISTS sp_registrar_curso;
DROP PROCEDURE IF EXISTS sp_actualizar_curso;
DROP PROCEDURE IF EXISTS sp_listar_cursos_alumno;

CREATE PROCEDURE sp_listar_cursos()
BEGIN
SELECT c.idCurso, c.codigo, c.nombre, c.nivel, c.vacantes, c.costo,
       c.idDocente, d.nombreCompleto AS docente
FROM TB_Curso c
    INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
ORDER BY c.idCurso;
END;

CREATE PROCEDURE sp_obtener_curso(IN p_idCurso INT)
BEGIN
SELECT c.idCurso, c.codigo, c.nombre, c.nivel, c.vacantes, c.costo,
       c.idDocente, d.nombreCompleto AS docente
FROM TB_Curso c
    INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
WHERE c.idCurso = p_idCurso;
END;

CREATE PROCEDURE sp_registrar_curso(
    IN p_codigo    VARCHAR(10),
    IN p_nombre    VARCHAR(100),
    IN p_nivel     VARCHAR(20),
    IN p_idDocente INT,
    IN p_vacantes  INT,
    IN p_costo     DECIMAL(8,2)
)
BEGIN
INSERT INTO TB_Curso (codigo, nombre, nivel, idDocente, vacantes, costo)
VALUES (p_codigo, p_nombre, p_nivel, p_idDocente, p_vacantes, p_costo);
END;

CREATE PROCEDURE sp_actualizar_curso(
    IN p_idCurso   INT,
    IN p_codigo    VARCHAR(10),
    IN p_nombre    VARCHAR(100),
    IN p_nivel     VARCHAR(20),
    IN p_idDocente INT,
    IN p_vacantes  INT,
    IN p_costo     DECIMAL(8,2)
)
BEGIN
UPDATE TB_Curso
SET codigo    = p_codigo,
    nombre    = p_nombre,
    nivel     = p_nivel,
    idDocente = p_idDocente,
    vacantes  = p_vacantes,
    costo     = p_costo
WHERE idCurso = p_idCurso;
END;

CREATE PROCEDURE sp_listar_cursos_alumno(IN p_idAlumno INT)
BEGIN
SELECT cu.codigo, cu.nombre, cu.nivel,
       d.nombreCompleto AS docente, m.periodo, m.nota
FROM TB_Matricula m
    INNER JOIN TB_Curso cu  ON m.idCurso = cu.idCurso
    INNER JOIN TB_Docente d ON cu.idDocente = d.idDocente
WHERE m.idAlumno = p_idAlumno
ORDER BY m.periodo DESC, cu.nombre;
END;

-- =====================================================================
-- PROCEDIMIENTOS: CATALOGO (CONSULTA PUBLICA)
-- =====================================================================

-- Con p_texto o p_nivel vacios no se aplica ese filtro
CREATE PROCEDURE sp_buscar_cursos(
    IN p_texto VARCHAR(100),
    IN p_nivel VARCHAR(20)
)
BEGIN
SELECT c.idCurso, c.codigo, c.nombre, c.nivel, c.vacantes, c.costo,
       c.idDocente, d.nombreCompleto AS docente
FROM TB_Curso c
    INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
WHERE (c.nombre LIKE CONCAT('%', p_texto, '%') OR c.codigo LIKE CONCAT('%', p_texto, '%'))
  AND (p_nivel = '' OR c.nivel = p_nivel)
ORDER BY c.nombre;
END;

-- =====================================================================
-- PROCEDIMIENTOS: MANTENIMIENTO DE ALUMNOS
-- =====================================================================

CREATE PROCEDURE sp_listar_carreras()
BEGIN
SELECT idCarrera, nombre
FROM TB_Carrera
ORDER BY nombre;
END;

CREATE PROCEDURE sp_listar_alumnos()
BEGIN
SELECT a.idAlumno, a.codigo, a.nombres, a.apellidos, a.correo,
       a.ciclo, a.estado, a.idCarrera, c.nombre AS carrera, a.ultimoAcceso
FROM TB_Alumno a
    INNER JOIN TB_Carrera c ON a.idCarrera = c.idCarrera
ORDER BY a.apellidos, a.nombres;
END;

CREATE PROCEDURE sp_obtener_alumno(IN p_idAlumno INT)
BEGIN
SELECT a.idAlumno, a.codigo, a.nombres, a.apellidos, a.correo,
       a.ciclo, a.estado, a.idCarrera, c.nombre AS carrera, a.ultimoAcceso
FROM TB_Alumno a
    INNER JOIN TB_Carrera c ON a.idCarrera = c.idCarrera
WHERE a.idAlumno = p_idAlumno;
END;

-- La clave inicial del alumno es su propio codigo
CREATE PROCEDURE sp_registrar_alumno(
    IN p_codigo    VARCHAR(10),
    IN p_nombres   VARCHAR(50),
    IN p_apellidos VARCHAR(50),
    IN p_correo    VARCHAR(80),
    IN p_idCarrera INT,
    IN p_ciclo     INT
)
BEGIN
INSERT INTO TB_Alumno (codigo, clave, nombres, apellidos, correo, idCarrera, ciclo)
VALUES (p_codigo, SHA2(p_codigo, 256), p_nombres, p_apellidos, p_correo, p_idCarrera, p_ciclo);
END;

CREATE PROCEDURE sp_actualizar_alumno(
    IN p_idAlumno  INT,
    IN p_codigo    VARCHAR(10),
    IN p_nombres   VARCHAR(50),
    IN p_apellidos VARCHAR(50),
    IN p_correo    VARCHAR(80),
    IN p_idCarrera INT,
    IN p_ciclo     INT
)
BEGIN
UPDATE TB_Alumno
SET codigo    = p_codigo,
    nombres   = p_nombres,
    apellidos = p_apellidos,
    correo    = p_correo,
    idCarrera = p_idCarrera,
    ciclo     = p_ciclo
WHERE idAlumno = p_idAlumno;
END;

-- Activa o desactiva: no se elimina para conservar sus matriculas
CREATE PROCEDURE sp_cambiar_estado_alumno(IN p_idAlumno INT)
BEGIN
UPDATE TB_Alumno
SET estado = 1 - estado
WHERE idAlumno = p_idAlumno;
END;

-- =====================================================================
-- PROCEDIMIENTOS: NOTAS (DOCENTE)
-- =====================================================================

CREATE PROCEDURE sp_listar_alumnos_curso(
    IN p_idCurso INT,
    IN p_periodo VARCHAR(7)
)
BEGIN
SELECT m.idMatricula, m.nota, a.codigo, a.nombres, a.apellidos, a.correo
FROM TB_Matricula m
    INNER JOIN TB_Alumno a ON m.idAlumno = a.idAlumno
WHERE m.idCurso = p_idCurso
  AND m.periodo = p_periodo
ORDER BY a.apellidos, a.nombres;
END;

-- p_idCurso evita que se cambie la nota de una matricula de otro curso
CREATE PROCEDURE sp_registrar_nota(
    IN p_idMatricula INT,
    IN p_idCurso     INT,
    IN p_nota        DECIMAL(4,2)
)
BEGIN
UPDATE TB_Matricula
SET nota = p_nota
WHERE idMatricula = p_idMatricula AND idCurso = p_idCurso;
END;

-- =====================================================================
-- PROCEDIMIENTOS: BOLETA Y REPORTES
-- =====================================================================

-- Una fila por curso de la boleta. Solo la encuentra si es del alumno
CREATE PROCEDURE sp_obtener_boleta(
    IN p_idBoleta INT,
    IN p_idAlumno INT
)
BEGIN
SELECT b.idBoleta, b.periodo, b.fecha, b.total,
       c.codigo, c.nombre, c.costo, d.nombreCompleto AS docente
FROM TB_Boleta b
    INNER JOIN TB_Matricula m ON m.idBoleta = b.idBoleta
    INNER JOIN TB_Curso c     ON m.idCurso = c.idCurso
    INNER JOIN TB_Docente d   ON c.idDocente = d.idDocente
WHERE b.idBoleta = p_idBoleta
  AND b.idAlumno = p_idAlumno
ORDER BY c.nombre;
END;

CREATE PROCEDURE sp_listar_periodos()
BEGIN
SELECT DISTINCT periodo
FROM TB_Matricula
ORDER BY periodo DESC;
END;

-- Totales del panel principal
CREATE PROCEDURE sp_resumen(IN p_periodo VARCHAR(7))
BEGIN
SELECT (SELECT COUNT(*) FROM TB_Alumno WHERE estado = 1)            AS alumnos,
       (SELECT COUNT(*) FROM TB_Docente)                            AS docentes,
       (SELECT COUNT(*) FROM TB_Curso)                              AS cursos,
       (SELECT COUNT(*) FROM TB_Matricula WHERE periodo = p_periodo) AS matriculas,
       (SELECT COALESCE(SUM(total), 0) FROM TB_Boleta WHERE periodo = p_periodo) AS ingresos;
END;

-- Reporte 1: matriculados, promedio e ingresos por curso
CREATE PROCEDURE sp_reporte_cursos(IN p_periodo VARCHAR(7))
BEGIN
SELECT c.codigo, c.nombre, c.nivel, d.nombreCompleto AS docente,
       COUNT(*) AS alumnos, AVG(m.nota) AS promedio, SUM(c.costo) AS ingresos
FROM TB_Matricula m
    INNER JOIN TB_Curso c   ON m.idCurso = c.idCurso
    INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
WHERE m.periodo = p_periodo
GROUP BY c.idCurso, c.codigo, c.nombre, c.nivel, d.nombreCompleto
ORDER BY alumnos DESC, c.nombre;
END;

-- Reporte 2: boletas emitidas. Las que quedaron sin cursos no se listan
CREATE PROCEDURE sp_reporte_boletas(IN p_periodo VARCHAR(7))
BEGIN
SELECT b.idBoleta, b.fecha, b.total, a.codigo, a.nombres, a.apellidos,
       ca.nombre AS carrera, COUNT(*) AS cursos
FROM TB_Boleta b
    INNER JOIN TB_Matricula m ON m.idBoleta = b.idBoleta
    INNER JOIN TB_Alumno a    ON b.idAlumno = a.idAlumno
    INNER JOIN TB_Carrera ca  ON a.idCarrera = ca.idCarrera
WHERE b.periodo = p_periodo
GROUP BY b.idBoleta, b.fecha, b.total, a.codigo, a.nombres, a.apellidos, ca.nombre
ORDER BY b.idBoleta DESC;
END;
