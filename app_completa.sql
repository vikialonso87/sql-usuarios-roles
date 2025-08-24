
-- SECCIÓN 1: CREACIÓN DE TABLAS


-- Tabla de usuarios: almacena datos personales
CREATE TABLE usuarios(
    id INTEGER PRIMARY KEY AUTOINCREMENT,   -- Identificador único autoincremental
    nombre VARCHAR(50) NOT NULL,            -- Nombre (obligatorio)
    apellidos VARCHAR(50) NOT NULL,         -- Apellidos (obligatorio)
    email VARCHAR(100) UNIQUE NOT NULL,     -- Email único y obligatorio
    fecha_alta DATE DEFAULT CURRENT_DATE,   -- Fecha de alta (por defecto la actual)
    activo BOOLEAN DEFAULT 1,               -- Usuario activo (1 = sí, 0 = no)
    edad INTEGER CHECK (edad BETWEEN 0 AND 120) -- Restricción de edad válida
);

-- Tabla de roles: define los roles posibles
CREATE TABLE roles(
    id INTEGER PRIMARY KEY AUTOINCREMENT,   -- Identificador único autoincremental
    nombre VARCHAR(50) UNIQUE NOT NULL,     -- Nombre del rol (único y obligatorio)
    descripcion VARCHAR(100)                -- Descripción opcional del rol
);

-- Tabla intermedia usuarios_roles: relación N:M
CREATE TABLE usuarios_roles(
    usuario_id INTEGER NOT NULL,            -- FK al usuario
    rol_id INTEGER NOT NULL,                -- FK al rol

    PRIMARY KEY (usuario_id, rol_id),       -- Clave primaria compuesta

    FOREIGN KEY (usuario_id) REFERENCES usuarios(id), -- Relación con usuarios
    FOREIGN KEY (rol_id) REFERENCES roles(id)         -- Relación con roles
);


-- SECCIÓN 2: INSERCIÓN DE DATOS


-- Insertar usuarios
INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Maria', 'Alonso Gomez', 'maria@gmail.com', '2025-08-24', 1, 23);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Juan', 'Garcia Garcia', 'juan@yahoo.es', '2025-08-23', 0, 58);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Pepe', 'Ramirez Sanchez', 'pepe@hotmail.com', '2025-08-24', 1, 44);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Pilar', 'Ortiz Fontelos', 'pilar@gmail.com', '2025-08-24', 0, 20);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Jose Luis', 'Guzman Lopez', 'joseluis@yahoo.es', '2025-08-24', 1, 55);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Beatriz', 'Alonso Bargueño', 'beatriz@gmail.com', '2025-08-23', 0, 44);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Victoria', 'Alonso Navarro', 'victoria@hotmail.com', '2025-08-24', 1, 38);

INSERT INTO usuarios(nombre, apellidos, email, fecha_alta, activo, edad)
VALUES('Javier', 'Collado Villalba', 'javier@gmail.com', '2025-08-24', 1, 50);

-- Insertar roles
INSERT INTO roles (nombre, descripcion) VALUES ('admin', 'Administrador del sistema');
INSERT INTO roles (nombre, descripcion) VALUES ('editor', 'Puede crear y modificar contenido');
INSERT INTO roles (nombre, descripcion) VALUES ('viewer', 'Solo lectura');

-- Insertar asignaciones de roles a usuarios
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(1,1); -- María → admin
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(2,3); -- Juan → viewer
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(3,2); -- Pepe → editor
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(4,3); -- Pilar → viewer
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(5,3); -- Jose Luis → viewer
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(6,1); -- Beatriz → admin
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(7,2); -- Victoria → editor
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(8,3); -- Javier → viewer
INSERT INTO usuarios_roles(usuario_id, rol_id) VALUES(3,3); -- Pepe → viewer (tiene 2 roles)


-- SECCIÓN 3: CONSULTAS DE PRUEBA


-- Mostrar usuarios con sus roles (solo los que tienen rol asignado)
SELECT u.nombre, u.apellidos, u.email, r.nombre AS rol
FROM usuarios u
JOIN usuarios_roles ur ON u.id = ur.usuario_id
JOIN roles r ON r.id = ur.rol_id
ORDER BY u.nombre, r.nombre;

-- Mostrar todos los usuarios (aunque no tengan rol)
SELECT u.nombre, u.apellidos, u.email, r.nombre AS rol
FROM usuarios u
LEFT JOIN usuarios_roles ur ON u.id = ur.usuario_id
LEFT JOIN roles r ON r.id = ur.rol_id
ORDER BY u.nombre;

-- Contar cuántos roles tiene cada usuario
SELECT u.nombre, u.apellidos, COUNT(ur.rol_id) AS num_roles
FROM usuarios u
LEFT JOIN usuarios_roles ur ON u.id = ur.usuario_id
GROUP BY u.id, u.nombre, u.apellidos
ORDER BY num_roles DESC, u.nombre;

-- Ver usuarios con más de un rol
SELECT u.nombre, u.apellidos, COUNT(ur.usuario_id) AS num_roles
FROM usuarios u
JOIN usuarios_roles ur ON u.id = ur.usuario_id
GROUP BY u.id, u.nombre, u.apellidos
HAVING COUNT(*) > 1;

-- Contar cuántos usuarios tiene cada rol
SELECT r.nombre AS rol, COUNT(ur.usuario_id) AS num_usuarios
FROM roles r
LEFT JOIN usuarios_roles ur ON r.id = ur.rol_id
GROUP BY r.id, r.nombre
ORDER BY num_usuarios DESC, r.nombre;


-- SECCIÓN 4: UPDATE Y DELETE

-- Ver datos del usuario con id=2 (Juan)
SELECT * FROM usuarios WHERE id = 2;

-- Activar a Juan (cambiar activo = 1)
UPDATE usuarios
SET activo = 1
WHERE id = 2;

-- Eliminar a Javier (id=8): primero sus roles y luego al usuario
DELETE FROM usuarios_roles
WHERE usuario_id = 8;

DELETE FROM usuarios
WHERE id = 8;


