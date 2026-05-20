ALTER TABLE persons4
ADD COLUMN phone VARCHAR(20);

ALTER TABLE persons4
DROP COLUMN phone;

ALTER TABLE persons4
ADD CHECK (email LIKE '%@%');

ALTER TABLE persons4
DROP CHECK email_check;

ALTER TABLE persons4
ADD UNIQUE (email);

ALTER TABLE persons4
DROP INDEX email_unique;

ALTER TABLE persons4
ADD CONSTRAINT email_unique UNIQUE (email);

ALTER TABLE persons4
DROP CONSTRAINT email_unique;

RENAME TABLE persons4 TO users;

RENAME phone TO phone_number IN TABLE users;

MODIFY COLUMN age INT NOT NULL;
MODIFY COLUMN email VARCHAR(100) NOT NULL;