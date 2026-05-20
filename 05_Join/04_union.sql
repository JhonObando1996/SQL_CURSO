//Union permite combinar los resultados de dos o más consultas SELECT. 
//Las consultas deben tener el mismo número de columnas y tipos de datos compatibles.

SELECT name FROM users
UNION
SELECT company_name FROM companies;

SELECT name FROM users
UNION
SELECT language_name FROM languages;


SELECT name FROM users
UNION
SELECT company_name FROM companies
UNION
SELECT language_name FROM languages;
