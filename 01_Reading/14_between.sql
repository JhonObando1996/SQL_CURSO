SELECT * FROM users WHERE age BETWEEN 20 AND 30;  
SELECT * FROM users WHERE age NOT BETWEEN 20 AND 30;

SELECT CONCAT(name,' ',surname) FROM users;  
SELECT CONCAT(name,' ',surname) as 'nombre_completo' FROM users;