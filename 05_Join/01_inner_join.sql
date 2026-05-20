// inner join sirve para obtener los registros que tienen coincidencia en ambas tablas

SELECT * FROM users 
INNER JOIN dni;

SELECT * FROM users
INNER JOIN dni
ON users.user_id = dni.user_id;

//nombre de usuarios con sus respectivos dni
SELECT u.name, d.dni_number
FROM users u
INNER JOIN dni d ON u.user_id = d.user_id;

//nombre de usuarios con sus respectiva empresa donde trabajan
SELECT u.name, c.company_name
FROM users u
INNER JOIN companies c ON u.company_id = c.company_id;


//nombre de usuarios con sus respectivos dni y lenguaje de programacion que manejan
SELECT u.name, d.dni_number, l.language_name
FROM users u
INNER JOIN dni d ON u.user_id = d.user_id
INNER JOIN users_languages ul ON u.user_id = ul.user_id
INNER JOIN languages l ON ul.language_id = l.language_id;
