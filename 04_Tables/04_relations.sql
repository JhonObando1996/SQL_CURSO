CREATE TABLE dni(
    dni_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    dni_number INT NOT NULL,
    user_id INT,
    unique (dni_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
)

CREATE TABLE companies(
    company_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
)

ALTER TABLE users
ADD COLUMN company_id INT,


ALTER TABLE users
ADD CONSTRAINT fk_companies
FOREIGN KEY (company_id) REFERENCES companies(company_id);

CREATE TABLE languages(
    language_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    language_name VARCHAR(50) NOT NULL
);

CREATE TABLE users_languages(
    user_language_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    language_id INT,
    foreign key (user_id) references users(user_id),
    foreign key (language_id) references languages(language_id)
    unique (user_id, language_id)
);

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


