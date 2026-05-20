UPDATE users SET age = 26 WHERE user_id = 1;
UPDATE users SET email = 'jhon.doe.updated@example.com' WHERE user_id = 1 AND name = 'jhon';

UPDATE users SET company_id = 1 WHERE user_id = 1;
UPDATE users SET company_id = 2 WHERE user_id = 2;
UPDATE users SET company_id = 3 WHERE user_id = 3;
UPDATE users SET company_id = 1 WHERE user_id = 4;