# Proyecto SQL — Usuarios y Roles

Este proyecto es una práctica de SQL para crear y gestionar una base de datos de **usuarios** y sus **roles**. Incluye tablas, inserción de datos, relaciones N:M, consultas de ejemplo y operaciones de actualización/eliminación.  



## Esquema de la base de datos

- **usuarios**
  - `id` → PK, autoincremental  
  - `nombre`, `apellidos` → NOT NULL  
  - `email` → UNIQUE, NOT NULL  
  - `fecha_alta` → DATE, DEFAULT `CURRENT_DATE`  
  - `activo` → BOOLEAN, DEFAULT `1`  
  - `edad` → CHECK (0–120)  

- **roles**
  - `id` → PK, autoincremental  
  - `nombre` → UNIQUE, NOT NULL  
  - `descripcion` → texto opcional  

- **usuarios_roles**
  - `usuario_id` → FK a `usuarios(id)`  
  - `rol_id` → FK a `roles(id)`  
  - PK compuesta `(usuario_id, rol_id)`  


## Cómo usarlo

1. Ejecuta **SECCIÓN 1**: `CREATE TABLE` en orden (`usuarios`, `roles`, `usuarios_roles`).  
2. Ejecuta **SECCIÓN 2**: `INSERT` de usuarios, roles y relaciones.  
3. Ejecuta las **consultas de ejemplo** (JOINs, GROUP BY, HAVING…).  
4. Prueba las operaciones de **UPDATE** y **DELETE** al final.  

En SQLite recuerda activar claves foráneas al inicio:  

PRAGMA foreign_keys = ON;

## Consultas principales

Usuarios con su rol (INNER JOIN):

SELECT u.nombre, u.apellidos, u.email, r.nombre AS rol
FROM usuarios u
JOIN usuarios_roles ur ON u.id = ur.usuario_id
JOIN roles r ON r.id = ur.rol_id
ORDER BY u.nombre, r.nombre;


## Todos los usuarios (aunque no tengan rol):

SELECT u.nombre, u.apellidos, u.email, r.nombre AS rol
FROM usuarios u
LEFT JOIN usuarios_roles ur ON u.id = ur.usuario_id
LEFT JOIN roles r ON r.id = ur.rol_id
ORDER BY u.nombre;


## Número de roles por usuario:

SELECT u.nombre, u.apellidos, COUNT(ur.rol_id) AS num_roles
FROM usuarios u
LEFT JOIN usuarios_roles ur ON u.id = ur.usuario_id
GROUP BY u.id, u.nombre, u.apellidos
ORDER BY num_roles DESC, u.nombre;


## Usuarios con más de un rol:

SELECT u.nombre, u.apellidos, COUNT(*) AS num_roles
FROM usuarios u
JOIN usuarios_roles ur ON u.id = ur.usuario_id
GROUP BY u.id, u.nombre, u.apellidos
HAVING COUNT(*) > 1;


## Usuarios por rol:

SELECT r.nombre AS rol, COUNT(ur.usuario_id) AS num_usuarios
FROM roles r
LEFT JOIN usuarios_roles ur ON r.id = ur.rol_id
GROUP BY r.id, r.nombre
ORDER BY num_usuarios DESC, r.nombre;

## Ejemplos de UPDATE y DELETE

Activar usuario (ej. Juan, id=2):

UPDATE usuarios SET activo = 1 WHERE id = 2;


Eliminar un usuario (ej. Javier, id=8):

DELETE FROM usuarios_roles WHERE usuario_id = 8;
DELETE FROM usuarios WHERE id = 8;

## Notas de diseño

Se usa PK compuesta en usuarios_roles para evitar duplicados.

email tiene restricción UNIQUE.

edad está limitada con un CHECK (0–120).

Los JOIN permiten relacionar usuarios ↔ roles.


