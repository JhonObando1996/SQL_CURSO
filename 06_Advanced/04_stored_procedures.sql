/*
Stored Procedures: Son un conjunto de instrucciones SQL que se almacenan en la base de datos 
y se pueden ejecutar como una sola unidad.
Las stored procedures pueden aceptar parámetros de entrada, realizar operaciones complejas 
y devolver resultados.
Las stored procedures pueden ser utilizadas para encapsular la lógica de negocio,
reutilizar código, mejorar la seguridad al restringir el acceso directo a las tablas,
y optimizar el rendimiento al reducir la cantidad de datos transferidos entre la aplicación 
y la base de datos.

*/

DELIMITER $$

CREATE PROCEDURE p_all_users()
BEGIN
    SELECT * FROM users;
END$$

DELIMITER ;

CALL p_all_users();


DELIMITER $$
CREATE PROCEDURE p_age_users(IN age_param INT)
BEGIN
    SELECT * FROM users
    WHERE age = age_param;
END$$
DELIMITER ;

CALL p_age_users(30);

DROP PROCEDURE p_age_users;