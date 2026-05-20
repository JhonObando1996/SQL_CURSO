SELECT * FROM users WHERE email IS NOT NULL OR age = 30;
SELECT * FROM users WHERE email IS NULL AND age = 30;


SELECT name, surname, IFNULL(age,0) AS age FROM users;
