CREATE DATABASE information;
USE information;

CREATE TABLE Persons(
    person_id INT PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE Hobbies(
    id INT PRIMARY KEY,
    name VARCHAR(100) CHECK(CHAR_LENGTH(name) > 4),
    personId INT NOT NULL,
    FOREIGN KEY (personId) REFERENCES Persons (person_id)
);