SELECT * FROM users HAVING age > 20;
SELECT name, age FROM users HAVING age > 20;
SELECT name, age FROM users GROUP BY age HAVING age > 20;