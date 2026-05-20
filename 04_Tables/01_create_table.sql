CREATE TABLE person(
    id INT,
    name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created date
);

CREATE TABLE persons2(
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created datetime
    unique (id)
);

CREATE TABLE persons3(
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created datetime,
    unique (id),
    CHECK (age >=18)
);

CREATE TABLE persons4(
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created datetime,
    unique (id),
    CHECK (age >=18),
    CHECK (email LIKE '%@%')
);

