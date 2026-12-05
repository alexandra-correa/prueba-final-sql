# Prueba Final SQL - Desafio Latam

Proyecto de evaluacion de conocimientos SQL utilizando PostgreSQL.

## Modelos desarrollados

### Modelo 1: Peliculas y Tags
- Relacion muchos a muchos mediante la tabla intermedia `peliculas_tags`.
- Insercion de cinco peliculas y cinco tags.
- Conteo de tags por pelicula mediante `LEFT JOIN` y `COUNT`.

### Modelo 2: Preguntas, Usuarios y Respuestas
- Relaciones mediante claves foraneas.
- Insercion de cinco usuarios, cinco preguntas y respuestas de prueba.
- Conteo de respuestas correctas por usuario.
- Conteo de usuarios que respondieron correctamente cada pregunta.
- Borrado en cascada mediante `ON DELETE CASCADE`.
- Restriccion de edad minima mediante `CHECK`.
- Campo email con restriccion `UNIQUE`.

## Archivos

- `sql/prueba_final_sql_postgresql.sql`: script principal para PostgreSQL local mediante `psql`.
- `sql/prueba_final_sql_supabase.sql`: version adaptada para Supabase SQL Editor.

## Ejecucion y validacion

El desarrollo y las consultas fueron ejecutados y comprobados mediante Supabase SQL Editor, utilizando PostgreSQL.

El equipo utilizado tiene restricciones de permisos para instalar PostgreSQL localmente. Por este motivo, la validacion se realizo en Supabase.

El script principal esta preparado para ejecutarse localmente mediante `psql` en una instalacion de PostgreSQL con permisos para crear bases de datos.

## Tecnologias

- PostgreSQL
- SQL
- Supabase
- Git
- GitHub
