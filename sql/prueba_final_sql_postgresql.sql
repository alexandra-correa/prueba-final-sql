-- ============================================================
-- PRUEBA FINAL SQL - DESAFIO LATAM
-- Script principal para PostgreSQL local mediante psql
-- Base de datos: prueba_final_alexandra_correa
-- ============================================================

CREATE DATABASE prueba_final_alexandra_correa;
\connect prueba_final_alexandra_correa

-- LIMPIEZA DE TABLAS
DROP TABLE IF EXISTS peliculas_tags CASCADE;
DROP TABLE IF EXISTS tags CASCADE;
DROP TABLE IF EXISTS peliculas CASCADE;
DROP TABLE IF EXISTS respuestas CASCADE;
DROP TABLE IF EXISTS preguntas CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

-- ============================================================
-- MODELO 1: PELICULAS Y TAGS
-- Relacion muchos a muchos
-- ============================================================

CREATE TABLE peliculas (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    anno INTEGER
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY,
    tag VARCHAR(32)
);

CREATE TABLE peliculas_tags (
    pelicula_id INTEGER NOT NULL REFERENCES peliculas(id),
    tag_id INTEGER NOT NULL REFERENCES tags(id),
    PRIMARY KEY (pelicula_id, tag_id)
);

-- REQUERIMIENTO 2: INSERTAR 5 PELICULAS Y 5 TAGS

INSERT INTO peliculas (id, nombre, anno) VALUES
(1, 'Interestelar', 2014),
(2, 'El origen', 2010),
(3, 'Titanic', 1997),
(4, 'Matrix', 1999),
(5, 'Coco', 2017);

INSERT INTO tags (id, tag) VALUES
(1, 'Ciencia ficcion'),
(2, 'Drama'),
(3, 'Aventura'),
(4, 'Romance'),
(5, 'Animacion');

-- Primera pelicula: 3 tags.
-- Segunda pelicula: 2 tags.
-- Las demas peliculas quedan sin tags.

INSERT INTO peliculas_tags (pelicula_id, tag_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 4);

-- REQUERIMIENTO 3: CONTAR TAGS POR PELICULA
-- LEFT JOIN permite mostrar peliculas sin tags con valor 0.

SELECT
    p.id,
    p.nombre,
    COUNT(pt.tag_id) AS cantidad_tags
FROM peliculas AS p
LEFT JOIN peliculas_tags AS pt
    ON pt.pelicula_id = p.id
GROUP BY p.id, p.nombre
ORDER BY p.id;

-- ============================================================
-- MODELO 2: PREGUNTAS, USUARIOS Y RESPUESTAS
-- ============================================================

-- REQUERIMIENTO 4: CREAR TABLAS Y RELACIONES

CREATE TABLE preguntas (
    id INTEGER PRIMARY KEY,
    pregunta VARCHAR(255),
    respuesta_correcta VARCHAR
);

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    edad INTEGER
);

CREATE TABLE respuestas (
    id INTEGER PRIMARY KEY,
    respuesta VARCHAR(255),
    usuario_id INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
    pregunta_id INTEGER REFERENCES preguntas(id)
);

-- REQUERIMIENTO 5: INSERTAR 5 USUARIOS Y 5 PREGUNTAS

INSERT INTO usuarios (id, nombre, edad) VALUES
(1, 'Ana', 25),
(2, 'Carlos', 30),
(3, 'Maria', 28),
(4, 'Pedro', 35),
(5, 'Laura', 22);

INSERT INTO preguntas (id, pregunta, respuesta_correcta) VALUES
(1, '¿Cuanto es 2 + 2?', '4'),
(2, '¿Cual es la capital de Chile?', 'Santiago'),
(3, '¿Cuanto es 5 x 5?', '25'),
(4, '¿De que color es el cielo despejado?', 'Azul'),
(5, '¿Cuantos dias tiene una semana?', '7');

-- Pregunta 1: dos respuestas correctas de usuarios distintos.
-- Pregunta 2: una respuesta correcta.
-- Preguntas 3 y 4: respuestas incorrectas.
-- Pregunta 5: sin respuestas.

INSERT INTO respuestas (id, respuesta, usuario_id, pregunta_id) VALUES
(1, '4', 1, 1),
(2, '4', 2, 1),
(3, 'Santiago', 3, 2),
(4, 'Valparaiso', 4, 2),
(5, '20', 1, 3),
(6, 'Verde', 2, 4);

-- ============================================================
-- REQUERIMIENTO 6: RESPUESTAS CORRECTAS POR USUARIO
-- ============================================================

SELECT
    u.id,
    u.nombre,
    COUNT(r.id) FILTER (
        WHERE r.respuesta = p.respuesta_correcta
    ) AS respuestas_correctas
FROM usuarios AS u
LEFT JOIN respuestas AS r
    ON r.usuario_id = u.id
LEFT JOIN preguntas AS p
    ON p.id = r.pregunta_id
GROUP BY u.id, u.nombre
ORDER BY u.id;

-- ============================================================
-- REQUERIMIENTO 7: USUARIOS QUE RESPONDIERON CORRECTAMENTE
-- POR PREGUNTA
-- ============================================================

SELECT
    p.id,
    p.pregunta,
    COUNT(DISTINCT r.usuario_id) FILTER (
        WHERE r.respuesta = p.respuesta_correcta
    ) AS usuarios_respuesta_correcta
FROM preguntas AS p
LEFT JOIN respuestas AS r
    ON r.pregunta_id = p.id
GROUP BY p.id, p.pregunta
ORDER BY p.id;

-- ============================================================
-- REQUERIMIENTO 8: BORRADO EN CASCADA
-- ============================================================

-- Revisar respuestas de Ana antes de eliminarla.
SELECT *
FROM respuestas
WHERE usuario_id = 1;

-- Eliminar el primer usuario.
DELETE FROM usuarios
WHERE id = 1;

-- Estas consultas deben devolver cero filas.
SELECT *
FROM respuestas
WHERE usuario_id = 1;

SELECT *
FROM usuarios
WHERE id = 1;

-- ============================================================
-- REQUERIMIENTO 9: RESTRICCION DE EDAD MINIMA DE 18
-- ============================================================

ALTER TABLE usuarios
ADD CONSTRAINT usuarios_edad_minima
CHECK (edad >= 18);

-- ============================================================
-- REQUERIMIENTO 10: AGREGAR EMAIL UNICO
-- ============================================================

ALTER TABLE usuarios
ADD COLUMN email VARCHAR(255);

UPDATE usuarios
SET email = CASE id
    WHEN 2 THEN 'carlos@ejemplo.com'
    WHEN 3 THEN 'maria@ejemplo.com'
    WHEN 4 THEN 'pedro@ejemplo.com'
    WHEN 5 THEN 'laura@ejemplo.com'
END;

ALTER TABLE usuarios
ADD CONSTRAINT usuarios_email_unico UNIQUE (email);

-- COMPROBACION FINAL
SELECT id, nombre, edad, email
FROM usuarios
ORDER BY id;

-- ============================================================
-- PRUEBAS NEGATIVAS OPCIONALES
-- Ejecutar por separado, no junto con el script completo.
-- Ambas sentencias deben generar un error por la restriccion.
-- ============================================================

-- Prueba de edad: debe fallar.
-- INSERT INTO usuarios (id, nombre, edad, email)
-- VALUES (6, 'Usuario Menor', 16, 'menor@ejemplo.com');

-- Prueba de email duplicado: debe fallar.
-- INSERT INTO usuarios (id, nombre, edad, email)
-- VALUES (7, 'Usuario Duplicado', 25, 'carlos@ejemplo.com');
