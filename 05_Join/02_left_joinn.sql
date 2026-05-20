// Left Join sirve para obtener todos los registros de la tabla de la izquierda (users)
//y los registros coincidentes de la tabla de la derecha (dni). 
//Si no hay coincidencia, se mostrarán NULL en las columnas de la tabla de la derecha. 

SELECT * FROM users
LEFT JOIN dni
ON users.user_id = dni.user_id;

SELECT name, dni_number FROM users
LEFT JOIN dni
ON users.user_id = dni.user_id;


//nombre de usuarios con sus respectivos dni
SELECT u.name, d.dni_number
FROM users u
LEFT JOIN dni d ON u.user_id = d.user_id;

//nombre de usuarios con sus respectiva empresa donde trabajan
SELECT u.name, c.company_name
FROM users u
LEFT JOIN companies c ON u.company_id = c.company_id;


//nombre de usuarios con sus respectivos dni y lenguaje de programacion que manejan
SELECT u.name, d.dni_number, l.language_name
FROM users u
LEFT JOIN dni d ON u.user_id = d.user_id
LEFT JOIN users_languages ul ON u.user_id = ul.user_id
LEFT JOIN languages l ON ul.language_id = l.language_id;
