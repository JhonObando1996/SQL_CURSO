INSERT INTO users (name, surname, email, age) VALUES ('jhon', 'doe', 'jhon.doe@example.com', 25);
INSERT INTO users (name, surname, email, age) VALUES ('maria', 'garcia', 'maria.garcia@example.com', 30);

INSERT INTO dni (dni_number, user_id) VALUES ('0984512032', 1);
INSERT INTO dni (dni_number, user_id) VALUES ('1708563214', 2);
INSERT INTO dni (dni_number, user_id) VALUES ('1234567890', 3);
INSERT INTO dni (dni_number, user_id) VALUES ('0987654321', 4);


INSERT INTO companies (company_name) VALUES ('TechCorp');
INSERT INTO companies (company_name) VALUES ('InnovateX');
INSERT INTO companies (company_name) VALUES ('Global Solutions');

INSERT INTO languages (language_name) VALUES ('python');
INSERT INTO languages (language_name) VALUES ('java');
INSERT INTO languages (language_name) VALUES ('javascript');    
INSERT INTO languages (language_name) VALUES ('c++');
INSERT INTO languages (language_name) VALUES ('ruby');
INSERT INTO languages (language_name) VALUES ('go');

INSERT INTO users_languages (user_id, language_id) VALUES (1, 1);
INSERT INTO users_languages (user_id, language_id) VALUES (1, 2);
INSERT INTO users_languages (user_id, language_id) VALUES (2, 3);
INSERT INTO users_languages (user_id, language_id) VALUES (2, 4);
INSERT INTO users_languages (user_id, language_id) VALUES (3, 5);
INSERT INTO users_languages (user_id, language_id) VALUES (3, 6);
INSERT INTO users_languages (user_id, language_id) VALUES (4, 1);
INSERT INTO users_languages (user_id, language_id) VALUES (4, 3);