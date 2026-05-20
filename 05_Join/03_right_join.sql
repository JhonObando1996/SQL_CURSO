// Right Join: Devuelve todas las filas de la tabla de la derecha (dni) 
//y las filas coincidentes de la tabla de la izquierda (users). 
//Si no hay coincidencia, se rellenará con NULL.

SELECT * FROM users
RIGHT JOIN dni
ON users.user_id = dni.user_id;

SELECT name, dni_number FROM users
RIGHT JOIN dni
ON users.user_id = dni.user_id;


//nombre de usuarios con sus respectivos dni
SELECT u.name, d.dni_number
FROM users u
RIGHT JOIN dni d ON u.user_id = d.user_id;

//nombre de usuarios con sus respectiva empresa donde trabajan
SELECT u.name, c.company_name
FROM users u
RIGHT JOIN companies c ON u.company_id = c.company_id;


//nombre de usuarios con sus respectivos dni y lenguaje de programacion que manejan
SELECT u.name, d.dni_number, l.language_name
FROM users u
RIGHT JOIN dni d ON u.user_id = d.user_id
RIGHT JOIN users_languages ul ON u.user_id = ul.user_id
RIGHT JOIN languages l ON ul.language_id = l.language_id;
