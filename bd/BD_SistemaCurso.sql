DROP DATABASE IF EXISTS BD_SistemaCurso;

CREATE DATABASE BD_SistemaCurso
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE BD_SistemaCurso;

-- =====================================================================
-- TABLAS
-- =====================================================================

CREATE TABLE TB_Especialidad (
                                 idEspecialidad  INT          NOT NULL AUTO_INCREMENT,
                                 nombre          VARCHAR(30)  NOT NULL,
                                 PRIMARY KEY (idEspecialidad),
                                 UNIQUE KEY uk_especialidad_nombre (nombre)
);

CREATE TABLE TB_Docente (
                            idDocente       INT           NOT NULL AUTO_INCREMENT,
                            nombreCompleto  VARCHAR(60)   NOT NULL,
                            correo          VARCHAR(80)   NOT NULL,
                            idEspecialidad  INT           NOT NULL,
                            horasSemanales  INT           NOT NULL,
                            tarifaHora      DECIMAL(10,2) NOT NULL,
                            fechaIngreso    DATE          NOT NULL,
                            PRIMARY KEY (idDocente),
                            UNIQUE KEY uk_docente_correo (correo),
                            CONSTRAINT fk_docente_especialidad FOREIGN KEY (idEspecialidad)
                                REFERENCES TB_Especialidad (idEspecialidad),
                            CONSTRAINT ck_docente_horas  CHECK (horasSemanales BETWEEN 4 AND 40),
                            CONSTRAINT ck_docente_tarifa CHECK (tarifaHora BETWEEN 25.00 AND 200.00)
);

CREATE TABLE TB_Curso (
                          idCurso    INT          NOT NULL AUTO_INCREMENT,
                          codigo     VARCHAR(10)  NOT NULL,
                          nombre     VARCHAR(100) NOT NULL,
                          nivel      VARCHAR(20)  NOT NULL,
                          idDocente  INT          NOT NULL,
                          vacantes   INT          NOT NULL DEFAULT 20,
                          costo      DECIMAL(8,2) NOT NULL DEFAULT 150.00,
                          PRIMARY KEY (idCurso),
                          UNIQUE KEY uk_curso_codigo (codigo),
                          CONSTRAINT fk_curso_docente FOREIGN KEY (idDocente)
                              REFERENCES TB_Docente (idDocente),
                          CONSTRAINT ck_curso_nivel CHECK (nivel IN ('basico', 'intermedio', 'avanzado')),
                          CONSTRAINT ck_curso_vacantes CHECK (vacantes >= 0),
                          CONSTRAINT ck_curso_costo CHECK (costo >= 0)
);

CREATE TABLE TB_Rol (
                        idRol        INT          NOT NULL AUTO_INCREMENT,
                        nombre       VARCHAR(30)  NOT NULL,
                        descripcion  VARCHAR(100) NULL,
                        PRIMARY KEY (idRol),
                        UNIQUE KEY uk_rol_nombre (nombre)
);

CREATE TABLE TB_Usuario (
                            idUsuario      INT          NOT NULL AUTO_INCREMENT,
                            usuario        VARCHAR(30)  NOT NULL,
                            clave          CHAR(64)     NOT NULL,
                            nombres        VARCHAR(50)  NOT NULL,
                            apellidos      VARCHAR(50)  NOT NULL,
                            correo         VARCHAR(80)  NOT NULL,
                            idRol          INT          NOT NULL,
                            idDocente      INT          NULL,
                            estado         TINYINT(1)   NOT NULL DEFAULT 1,
                            fechaRegistro  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            ultimoAcceso   DATETIME     NULL,
                            PRIMARY KEY (idUsuario),
                            UNIQUE KEY uk_usuario_usuario (usuario),
                            UNIQUE KEY uk_usuario_correo (correo),
                            CONSTRAINT fk_usuario_rol FOREIGN KEY (idRol)
                                REFERENCES TB_Rol (idRol),
                            CONSTRAINT fk_usuario_docente FOREIGN KEY (idDocente)
                                REFERENCES TB_Docente (idDocente)
);

-- =====================================================================
-- DATOS
-- =====================================================================

INSERT INTO TB_Especialidad (idEspecialidad, nombre) VALUES
                                                         (1, 'Programación'),
                                                         (2, 'Base de Datos'),
                                                         (3, 'Redes'),
                                                         (4, 'Diseño Web'),
                                                         (5, 'Ciberseguridad'),
                                                         (6, 'Inteligencia Artificial'),
                                                         (7, 'Cloud Computing'),
                                                         (8, 'Gestión de Proyectos');

INSERT INTO TB_Docente (idDocente, nombreCompleto, correo, idEspecialidad, horasSemanales, tarifaHora, fechaIngreso) VALUES
                                                                                                                         (1,  'Juan Lopez',     'jlopez@cibertec.edu.pe',    5, 20, 50.00, '2021-03-01'),
                                                                                                                         (2,  'Roberto Gomez',  'rgomez@cibertec.edu.pe',    1, 16, 42.50, '2022-08-15'),
                                                                                                                         (3,  'Julio Alvarez',  'jalvarez@cibertec.edu.pe',  1, 24, 45.00, '2020-01-10'),
                                                                                                                         (4,  'Jose Lopez',     'jolopez@cibertec.edu.pe',   4, 12, 38.00, '2023-04-20'),
                                                                                                                         (5,  'Juan Diaz',      'jdiaz@cibertec.edu.pe',     5, 18, 55.00, '2022-02-01'),
                                                                                                                         (6,  'Jorge Ventura',  'jventura@cibertec.edu.pe',  4, 20, 40.00, '2024-03-11'),
                                                                                                                         (7,  'Diana Ulloa',    'dulloa@cibertec.edu.pe',    2, 16, 48.75, '2021-09-06'),
                                                                                                                         (8,  'Carla Mendoza',  'cmendoza@cibertec.edu.pe',  6, 20, 60.00, '2022-05-16'),
                                                                                                                         (9,  'Luis Paredes',   'lparedes@cibertec.edu.pe',  3, 24, 44.00, '2019-08-05'),
                                                                                                                         (10, 'Ana Quispe',     'aquispe@cibertec.edu.pe',   2, 18, 47.50, '2023-03-13'),
                                                                                                                         (11, 'Miguel Castro',  'mcastro@cibertec.edu.pe',   7, 16, 65.00, '2024-01-08'),
                                                                                                                         (12, 'Rosa Huaman',    'rhuaman@cibertec.edu.pe',   8, 12, 52.00, '2020-10-19'),
                                                                                                                         (13, 'Pedro Salazar',  'psalazar@cibertec.edu.pe',  1, 30, 46.00, '2018-04-02'),
                                                                                                                         (14, 'Lucia Rojas',    'lrojas@cibertec.edu.pe',    4, 20, 41.50, '2025-02-17'),
                                                                                                                         (15, 'Fernando Vega',  'fvega@cibertec.edu.pe',     5,  8, 70.00, '2025-08-04');

-- OWASP no tiene vacantes y Spring Boot solo tiene una: sirven para probar el rollback
INSERT INTO TB_Curso (idCurso, codigo, nombre, nivel, idDocente, vacantes, costo) VALUES
                                                                                      (1,  'C454',  'Seguridad de Aplicaciones',          'avanzado',   1, 20, 200.00),
                                                                                      (2,  'C2626', 'Visual Basic',                       'intermedio', 2, 20, 150.00),
                                                                                      (3,  'C1515', 'Java',                               'basico',     3, 20, 150.00),
                                                                                      (4,  'C1212', 'Aplicaciones Móviles Android',       'basico',     4, 20, 150.00),
                                                                                      (5,  'C1518', 'OWASP',                              'avanzado',   5,  0, 150.00),
                                                                                      (6,  'C4554', 'Aplicaciones Móviles iOS',           'basico',     6, 20, 150.00),
                                                                                      (7,  'C4559', 'Python',                             'basico',     7, 20, 150.00),
                                                                                      (8,  'C2010', 'Base de Datos MySQL',                'basico',     10, 20, 150.00),
                                                                                      (9,  'C2011', 'SQL Server Avanzado',                'avanzado',   7, 20, 200.00),
                                                                                      (10, 'C3020', 'Redes y Comunicaciones',             'intermedio', 9, 20, 150.00),
                                                                                      (11, 'C3021', 'Cisco CCNA',                         'avanzado',   9, 20, 200.00),
                                                                                      (12, 'C4030', 'HTML5 y CSS3',                       'basico',     14, 20, 150.00),
                                                                                      (13, 'C4031', 'JavaScript y React',                 'intermedio', 6, 20, 150.00),
                                                                                      (14, 'C5040', 'Ethical Hacking',                    'avanzado',   15, 20, 200.00),
                                                                                      (15, 'C6050', 'Machine Learning con Python',        'intermedio', 8, 20, 150.00),
                                                                                      (16, 'C6051', 'Inteligencia Artificial Generativa', 'avanzado',   8, 20, 200.00),
                                                                                      (17, 'C7060', 'AWS Cloud Practitioner',             'basico',     11, 20, 150.00),
                                                                                      (18, 'C7061', 'Docker y Kubernetes',                'intermedio', 11, 20, 150.00),
                                                                                      (19, 'C8070', 'Gestión Ágil con Scrum',             'basico',     12, 20, 150.00),
                                                                                      (20, 'C1520', 'Lenguaje de Programación I',         'intermedio', 13, 20, 150.00),
                                                                                      (21, 'C1521', 'Spring Boot',                        'avanzado',   2,  1, 250.00);

INSERT INTO TB_Rol (idRol, nombre, descripcion) VALUES
                                                    (1, 'ADMINISTRADOR', 'Acceso total al sistema'),
                                                    (2, 'COORDINADOR',   'Gestiona cursos y docentes'),
                                                    (3, 'DOCENTE',       'Consulta sus cursos y sus datos');

-- Claves: admin123, coord123, docente123, inactivo123 (cifradas con SHA2)
INSERT INTO TB_Usuario (idUsuario, usuario, clave, nombres, apellidos, correo, idRol, idDocente, estado) VALUES
                                                                                                             (1, 'admin',       SHA2('admin123', 256),    'Administrador', 'del Sistema', 'admin@cibertec.edu.pe',    1, NULL, 1),
                                                                                                             (2, 'coordinador', SHA2('coord123', 256),    'Maria',         'Torres',      'mtorres@cibertec.edu.pe',  2, NULL, 1),
                                                                                                             (3, 'jperez',      SHA2('coord123', 256),    'Jorge',         'Perez',       'jperez@cibertec.edu.pe',   2, NULL, 1),
                                                                                                             (4, 'jlopez',      SHA2('docente123', 256),  'Juan',          'Lopez',       'jlopez@cibertec.edu.pe',   3, 1,    1),
                                                                                                             (5, 'dulloa',      SHA2('docente123', 256),  'Diana',         'Ulloa',       'dulloa@cibertec.edu.pe',   3, 7,    1),
                                                                                                             (6, 'rgomez',      SHA2('docente123', 256),  'Roberto',       'Gomez',       'rgomez@cibertec.edu.pe',   3, 2,    1),
                                                                                                             (7, 'cmendoza',    SHA2('docente123', 256),  'Carla',         'Mendoza',     'cmendoza@cibertec.edu.pe', 3, 8,    1),
                                                                                                             (8, 'psalazar',    SHA2('docente123', 256),  'Pedro',         'Salazar',     'psalazar@cibertec.edu.pe', 3, 13,   1),
                                                                                                             (9, 'inactivo',    SHA2('inactivo123', 256), 'Usuario',       'Bloqueado',   'inactivo@cibertec.edu.pe', 3, NULL, 0);

-- =====================================================================
-- AULA VIRTUAL: CARRERAS, ALUMNOS, BOLETAS Y MATRICULAS
-- =====================================================================

CREATE TABLE TB_Carrera (
                            idCarrera  INT          NOT NULL AUTO_INCREMENT,
                            nombre     VARCHAR(50)  NOT NULL,
                            PRIMARY KEY (idCarrera),
                            UNIQUE KEY uk_carrera_nombre (nombre)
);

CREATE TABLE TB_Alumno (
                           idAlumno      INT          NOT NULL AUTO_INCREMENT,
                           codigo        VARCHAR(10)  NOT NULL,
                           clave         CHAR(64)     NOT NULL,
                           nombres       VARCHAR(50)  NOT NULL,
                           apellidos     VARCHAR(50)  NOT NULL,
                           correo        VARCHAR(80)  NOT NULL,
                           idCarrera     INT          NOT NULL,
                           ciclo         INT          NOT NULL,
                           estado        TINYINT(1)   NOT NULL DEFAULT 1,
                           ultimoAcceso  DATETIME     NULL,
                           PRIMARY KEY (idAlumno),
                           UNIQUE KEY uk_alumno_codigo (codigo),
                           UNIQUE KEY uk_alumno_correo (correo),
                           CONSTRAINT fk_alumno_carrera FOREIGN KEY (idCarrera)
                               REFERENCES TB_Carrera (idCarrera),
                           CONSTRAINT ck_alumno_ciclo CHECK (ciclo BETWEEN 1 AND 6)
);

CREATE TABLE TB_Boleta (
                           idBoleta  INT          NOT NULL AUTO_INCREMENT,
                           idAlumno  INT          NOT NULL,
                           periodo   VARCHAR(7)   NOT NULL,
                           fecha     DATETIME     NOT NULL,
                           total     DECIMAL(8,2) NOT NULL DEFAULT 0,
                           PRIMARY KEY (idBoleta),
                           CONSTRAINT fk_boleta_alumno FOREIGN KEY (idAlumno)
                               REFERENCES TB_Alumno (idAlumno)
);

-- nota queda NULL hasta que el docente la registra
CREATE TABLE TB_Matricula (
                              idMatricula     INT         NOT NULL AUTO_INCREMENT,
                              idAlumno        INT         NOT NULL,
                              idCurso         INT         NOT NULL,
                              periodo         VARCHAR(7)  NOT NULL,
                              fechaMatricula  DATE        NOT NULL,
                              idBoleta        INT         NULL,
                              nota            DECIMAL(4,2) NULL,
                              PRIMARY KEY (idMatricula),
                              UNIQUE KEY uk_matricula (idAlumno, idCurso, periodo),
                              CONSTRAINT fk_matricula_alumno FOREIGN KEY (idAlumno)
                                  REFERENCES TB_Alumno (idAlumno),
                              CONSTRAINT fk_matricula_curso FOREIGN KEY (idCurso)
                                  REFERENCES TB_Curso (idCurso),
                              CONSTRAINT fk_matricula_boleta FOREIGN KEY (idBoleta)
                                  REFERENCES TB_Boleta (idBoleta),
                              CONSTRAINT ck_matricula_nota CHECK (nota BETWEEN 0 AND 20)
);

INSERT INTO TB_Carrera (idCarrera, nombre) VALUES
                                               (1, 'Desarrollo de Software'),
                                               (2, 'Computación e Informática'),
                                               (3, 'Redes y Comunicaciones'),
                                               (4, 'Ciberseguridad');

-- Claves de todos los alumnos: alumno123 (cifradas con SHA2)
-- El alumno i202610008 esta inactivo (estado = 0) y no debe poder ingresar
INSERT INTO TB_Alumno (idAlumno, codigo, clave, nombres, apellidos, correo, idCarrera, ciclo, estado) VALUES
                                                                                                          (1, 'i202610001', SHA2('alumno123', 256), 'Ana',      'Torres Quispe',  'i202610001@cibertec.edu.pe', 1, 3, 1),
                                                                                                          (2, 'i202610002', SHA2('alumno123', 256), 'Bruno',    'Salas Medina',   'i202610002@cibertec.edu.pe', 1, 3, 1),
                                                                                                          (3, 'i202610003', SHA2('alumno123', 256), 'Camila',   'Rojas Paredes',  'i202610003@cibertec.edu.pe', 2, 2, 1),
                                                                                                          (4, 'i202610004', SHA2('alumno123', 256), 'Diego',    'Huaman Ccori',   'i202610004@cibertec.edu.pe', 3, 4, 1),
                                                                                                          (5, 'i202610005', SHA2('alumno123', 256), 'Elena',    'Vargas Leon',    'i202610005@cibertec.edu.pe', 4, 1, 1),
                                                                                                          (6, 'i202610006', SHA2('alumno123', 256), 'Fabio',    'Castillo Ruiz',  'i202610006@cibertec.edu.pe', 1, 5, 1),
                                                                                                          (7, 'i202610007', SHA2('alumno123', 256), 'Gabriela', 'Paz Mendoza',    'i202610007@cibertec.edu.pe', 2, 3, 1),
                                                                                                          (8, 'i202610008', SHA2('alumno123', 256), 'Hugo',     'Ramos Silva',    'i202610008@cibertec.edu.pe', 1, 3, 0);

INSERT INTO TB_Matricula (idAlumno, idCurso, periodo, fechaMatricula) VALUES
                                                                          (1, 20, '2026-II', '2026-08-03'),
                                                                          (1, 8,  '2026-II', '2026-08-03'),
                                                                          (1, 12, '2026-II', '2026-08-03'),
                                                                          (1, 3,  '2026-II', '2026-08-03'),
                                                                          (2, 20, '2026-II', '2026-08-04'),
                                                                          (2, 8,  '2026-II', '2026-08-04'),
                                                                          (2, 1,  '2026-II', '2026-08-04'),
                                                                          (3, 8,  '2026-II', '2026-08-05'),
                                                                          (3, 12, '2026-II', '2026-08-05'),
                                                                          (4, 10, '2026-II', '2026-08-05'),
                                                                          (4, 11, '2026-II', '2026-08-05'),
                                                                          (5, 1,  '2026-II', '2026-08-06'),
                                                                          (5, 14, '2026-II', '2026-08-06'),
                                                                          (6, 21, '2026-II', '2026-08-06'),
                                                                          (6, 15, '2026-II', '2026-08-06'),
                                                                          (6, 20, '2026-II', '2026-08-06'),
                                                                          (7, 20, '2026-II', '2026-08-07'),
                                                                          (7, 3,  '2026-II', '2026-08-07'),
                                                                          (8, 20, '2026-II', '2026-08-07');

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

-- =====================================================================
-- PROCEDIMIENTOS: ESPECIALIDADES
-- =====================================================================

CREATE PROCEDURE sp_listar_especialidades()
BEGIN
SELECT idEspecialidad, nombre
FROM TB_Especialidad
ORDER BY nombre;
END;

-- =====================================================================
-- PROCEDIMIENTOS: DOCENTES
-- =====================================================================

CREATE PROCEDURE sp_listar_docentes()
BEGIN
SELECT d.idDocente, d.nombreCompleto, d.correo,
       d.idEspecialidad, e.nombre AS especialidad,
       d.horasSemanales, d.tarifaHora, d.fechaIngreso
FROM TB_Docente d
         INNER JOIN TB_Especialidad e ON d.idEspecialidad = e.idEspecialidad
ORDER BY d.idDocente;
END;

CREATE PROCEDURE sp_obtener_docente(IN p_idDocente INT)
BEGIN
SELECT d.idDocente, d.nombreCompleto, d.correo,
       d.idEspecialidad, e.nombre AS especialidad,
       d.horasSemanales, d.tarifaHora, d.fechaIngreso
FROM TB_Docente d
         INNER JOIN TB_Especialidad e ON d.idEspecialidad = e.idEspecialidad
WHERE d.idDocente = p_idDocente;
END;

CREATE PROCEDURE sp_registrar_docente(
    IN p_nombreCompleto VARCHAR(60),
    IN p_correo         VARCHAR(80),
    IN p_idEspecialidad INT,
    IN p_horasSemanales INT,
    IN p_tarifaHora     DECIMAL(10,2),
    IN p_fechaIngreso   DATE
)
BEGIN
INSERT INTO TB_Docente (nombreCompleto, correo, idEspecialidad, horasSemanales, tarifaHora, fechaIngreso)
VALUES (p_nombreCompleto, p_correo, p_idEspecialidad, p_horasSemanales, p_tarifaHora, p_fechaIngreso);
END;

CREATE PROCEDURE sp_actualizar_docente(
    IN p_idDocente      INT,
    IN p_nombreCompleto VARCHAR(60),
    IN p_correo         VARCHAR(80),
    IN p_idEspecialidad INT,
    IN p_horasSemanales INT,
    IN p_tarifaHora     DECIMAL(10,2),
    IN p_fechaIngreso   DATE
)
BEGIN
UPDATE TB_Docente
SET nombreCompleto = p_nombreCompleto,
    correo         = p_correo,
    idEspecialidad = p_idEspecialidad,
    horasSemanales = p_horasSemanales,
    tarifaHora     = p_tarifaHora,
    fechaIngreso   = p_fechaIngreso
WHERE idDocente = p_idDocente;
END;

CREATE PROCEDURE sp_eliminar_docente(IN p_idDocente INT)
BEGIN
DELETE FROM TB_Docente WHERE idDocente = p_idDocente;
END;

CREATE PROCEDURE sp_existe_correo_docente(
    IN p_correo    VARCHAR(80),
    IN p_idExcluir INT
)
BEGIN
SELECT COUNT(*) AS total
FROM TB_Docente
WHERE correo = p_correo AND idDocente <> p_idExcluir;
END;

-- =====================================================================
-- PROCEDIMIENTOS: CURSOS
-- =====================================================================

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

CREATE PROCEDURE sp_eliminar_curso(IN p_idCurso INT)
BEGIN
DELETE FROM TB_Curso WHERE idCurso = p_idCurso;
END;

-- =====================================================================
-- PROCEDIMIENTOS: USUARIOS (LOGIN Y SESION)
-- =====================================================================

CREATE PROCEDURE sp_login(
    IN p_usuario VARCHAR(30),
    IN p_clave   VARCHAR(50)
)
BEGIN
SELECT u.idUsuario, u.usuario, u.nombres, u.apellidos, u.correo,
       u.idRol, r.nombre AS rol, u.idDocente, u.ultimoAcceso
FROM TB_Usuario u
         INNER JOIN TB_Rol r ON u.idRol = r.idRol
WHERE u.usuario = p_usuario
  AND u.clave = SHA2(p_clave, 256)
  AND u.estado = 1;
END;

CREATE PROCEDURE sp_registrar_acceso(IN p_idUsuario INT)
BEGIN
UPDATE TB_Usuario SET ultimoAcceso = NOW() WHERE idUsuario = p_idUsuario;
END;

CREATE PROCEDURE sp_obtener_usuario(IN p_idUsuario INT)
BEGIN
SELECT u.idUsuario, u.usuario, u.nombres, u.apellidos, u.correo,
       u.idRol, r.nombre AS rol, u.idDocente, u.ultimoAcceso
FROM TB_Usuario u
         INNER JOIN TB_Rol r ON u.idRol = r.idRol
WHERE u.idUsuario = p_idUsuario;
END;

CREATE PROCEDURE sp_actualizar_datos_usuario(
    IN p_idUsuario INT,
    IN p_nombres   VARCHAR(50),
    IN p_apellidos VARCHAR(50),
    IN p_correo    VARCHAR(80)
)
BEGIN
UPDATE TB_Usuario
SET nombres   = p_nombres,
    apellidos = p_apellidos,
    correo    = p_correo
WHERE idUsuario = p_idUsuario;
END;

-- =====================================================================
-- PROCEDIMIENTOS: DOCENTE (SUS CURSOS)
-- =====================================================================

CREATE PROCEDURE sp_listar_cursos_docente(IN p_idDocente INT)
BEGIN
SELECT c.idCurso, c.codigo, c.nombre, c.nivel
FROM TB_Curso c
WHERE c.idDocente = p_idDocente
ORDER BY c.nombre;
END;

-- =====================================================================
-- PROCEDIMIENTOS: ALUMNOS (AULA VIRTUAL)
-- =====================================================================

CREATE PROCEDURE sp_login_alumno(
    IN p_codigo VARCHAR(10),
    IN p_clave  VARCHAR(50)
)
BEGIN
SELECT a.idAlumno, a.codigo, a.nombres, a.apellidos, a.correo,
       a.ciclo, a.idCarrera, c.nombre AS carrera, a.ultimoAcceso
FROM TB_Alumno a
         INNER JOIN TB_Carrera c ON a.idCarrera = c.idCarrera
WHERE a.codigo = p_codigo
  AND a.clave = SHA2(p_clave, 256)
  AND a.estado = 1;
END;

CREATE PROCEDURE sp_registrar_acceso_alumno(IN p_idAlumno INT)
BEGIN
UPDATE TB_Alumno SET ultimoAcceso = NOW() WHERE idAlumno = p_idAlumno;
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
-- PROCEDIMIENTOS: MATRICULA EN LINEA (TRANSACCION)
-- Ninguno hace COMMIT: la transaccion la controla Java
-- =====================================================================

-- Cursos en los que el alumno todavia no esta matriculado en el periodo
CREATE PROCEDURE sp_listar_cursos_disponibles(
    IN p_idAlumno INT,
    IN p_periodo  VARCHAR(7)
)
BEGIN
SELECT c.idCurso, c.codigo, c.nombre, c.nivel,
       d.nombreCompleto AS docente, c.vacantes, c.costo
FROM TB_Curso c
         INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
WHERE NOT EXISTS (
    SELECT 1 FROM TB_Matricula m
    WHERE m.idCurso = c.idCurso
      AND m.idAlumno = p_idAlumno
      AND m.periodo = p_periodo
)
ORDER BY c.nombre;
END;

-- 1. Crea la boleta y devuelve su id
CREATE PROCEDURE sp_registrar_boleta(
    IN  p_idAlumno INT,
    IN  p_periodo  VARCHAR(7),
    OUT p_idBoleta INT
)
BEGIN
INSERT INTO TB_Boleta (idAlumno, periodo, fecha)
VALUES (p_idAlumno, p_periodo, NOW());
SET p_idBoleta = LAST_INSERT_ID();
END;

-- 2. Descuenta una vacante: afecta 0 filas si ya no quedan
CREATE PROCEDURE sp_descontar_vacante(IN p_idCurso INT)
BEGIN
UPDATE TB_Curso
SET vacantes = vacantes - 1
WHERE idCurso = p_idCurso AND vacantes > 0;
END;

-- 3. Registra un curso de la boleta
CREATE PROCEDURE sp_registrar_matricula(
    IN p_idBoleta INT,
    IN p_idAlumno INT,
    IN p_idCurso  INT,
    IN p_periodo  VARCHAR(7)
)
BEGIN
INSERT INTO TB_Matricula (idAlumno, idCurso, periodo, fechaMatricula, idBoleta)
VALUES (p_idAlumno, p_idCurso, p_periodo, CURDATE(), p_idBoleta);
END;

-- 4. Suma el costo de los cursos de la boleta
CREATE PROCEDURE sp_actualizar_total_boleta(IN p_idBoleta INT)
BEGIN
UPDATE TB_Boleta
SET total = (
    SELECT COALESCE(SUM(c.costo), 0)
    FROM TB_Matricula m
             INNER JOIN TB_Curso c ON m.idCurso = c.idCurso
    WHERE m.idBoleta = p_idBoleta
)
WHERE idBoleta = p_idBoleta;
END;

-- =====================================================================
-- PROCEDIMIENTOS: ANULAR MATRICULA (TRANSACCION)
-- El total se recalcula con sp_actualizar_total_boleta
-- =====================================================================

-- Cursos del alumno en el periodo, con el id que se necesita para anular
CREATE PROCEDURE sp_listar_matriculas_alumno(
    IN p_idAlumno INT,
    IN p_periodo  VARCHAR(7)
)
BEGIN
SELECT m.idMatricula, m.idBoleta, c.codigo, c.nombre, c.nivel,
       d.nombreCompleto AS docente, c.costo
FROM TB_Matricula m
         INNER JOIN TB_Curso c   ON m.idCurso = c.idCurso
         INNER JOIN TB_Docente d ON c.idDocente = d.idDocente
WHERE m.idAlumno = p_idAlumno
  AND m.periodo = p_periodo
ORDER BY c.nombre;
END;

-- 1. Busca la matricula: solo la encuentra si es del alumno y del periodo
CREATE PROCEDURE sp_obtener_matricula(
    IN p_idMatricula INT,
    IN p_idAlumno    INT,
    IN p_periodo     VARCHAR(7)
)
BEGIN
SELECT idCurso, idBoleta
FROM TB_Matricula
WHERE idMatricula = p_idMatricula
  AND idAlumno = p_idAlumno
  AND periodo = p_periodo;
END;

-- 2. Elimina la matricula: afecta 0 filas si ya fue anulada
CREATE PROCEDURE sp_eliminar_matricula(
    IN p_idMatricula INT,
    IN p_idAlumno    INT
)
BEGIN
DELETE FROM TB_Matricula
WHERE idMatricula = p_idMatricula
  AND idAlumno = p_idAlumno;
END;

-- 3. Devuelve la vacante al curso
CREATE PROCEDURE sp_devolver_vacante(IN p_idCurso INT)
BEGIN
UPDATE TB_Curso
SET vacantes = vacantes + 1
WHERE idCurso = p_idCurso;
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

-- =====================================================================
-- COMPROBACION
-- =====================================================================

CALL sp_listar_especialidades();
CALL sp_listar_docentes();
CALL sp_listar_cursos();
CALL sp_login('admin', 'admin123');
CALL sp_listar_cursos_docente(13);
CALL sp_login_alumno('i202610001', 'alumno123');
CALL sp_login_alumno('i202610001', 'claveMala');
CALL sp_login_alumno('i202610008', 'alumno123');
CALL sp_listar_cursos_alumno(1);
CALL sp_listar_cursos_disponibles(1, '2027-I');
CALL sp_listar_matriculas_alumno(1, '2026-II');
CALL sp_buscar_cursos('java', '');
CALL sp_listar_alumnos();
CALL sp_listar_alumnos_curso(20, '2026-II');
CALL sp_resumen('2026-II');
CALL sp_reporte_cursos('2026-II');
CALL sp_reporte_boletas('2026-II');
CALL sp_obtener_boleta(1, 1);
