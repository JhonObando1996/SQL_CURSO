/*
Views: Son tablas virtuales basadas en el resultado de una consulta.
Una vista no almacena datos físicamente, sino que se genera dinámicamente cada vez que se consulta.
Las vistas pueden simplificar consultas complejas, proporcionar una capa de abstracción 
sobre las tablas subyacentes.
Las vistas pueden ser utilizadas para restringir el acceso a ciertos datos,
permitiendo a los usuarios consultar solo la información que necesitan sin exponer toda la tabla.
Las vistas también pueden ser utilizadas para mejorar la legibilidad y mantenibilidad de las consultas,
al encapsular la lógica de consulta en una vista reutilizable.
*/

CREATE VIEW  if NOT EXISTS v_adult_users AS
SELECT name, age
FROM users
WHERE age >= 18;

SELECT * FROM v_adult_users;

DROP VIEW v_adult_users;