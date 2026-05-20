SELECT * FROM users where NOT email = 'jhon@gmail.com';
SELECT * FROM users where NOT email LIKE  '%gmail.com';
SELECT * FROM users where NOT email LIKE  'jhon%';

SELECT * FROM users WHERE  NOT email = 'jhon@gmail.com' AND age=26;
SELECT * FROM users WHERE  NOT email = 'jhon@gmail.com' OR age=26;