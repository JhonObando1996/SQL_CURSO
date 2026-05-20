SELECT name, init_date as 'fecha_inicio' FROM users WHERE age BETWEEN 20 AND 30;
SELECT name, init_date as 'fecha_inicio' FROM users WHERE age NOT BETWEEN 20 AND 30;