SET NAMES utf8mb4;
-- Supprimer la base de démonstration si elle existe.
DROP DATABASE IF EXISTS skillnest;
-- Créer la base SkillNest.
CREATE DATABASE skillnest;
-- Sélectionner la base.
USE skillnest;

-- Créer les catégories du catalogue.
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE DEFAULT (CURRENT_DATE)
);

-- Créer les cours et leur lien avec les catégories.
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    description VARCHAR(255) NOT NULL,
    instructor  VARCHAR(100) NOT NULL,
    level ENUM ('debutant', 'intermediaire','avance') NOT NULL,
    language ENUM ('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duration DECIMAL (5,2) NOT NULL CHECK (duration > 0),
    price DECIMAL (10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    note DECIMAL (2,1)  NULL CHECK (note >= 0 AND note <= 5),
    enrolled INT NOT NULL DEFAULT 0 CHECK (ENROLLED >= 0),
    status ENUM ('publie','brouillon') NOT NULL DEFAULT 'brouillon',
    publication_date DATE NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE

);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_email UNIQUE (email)
);

CREATE TABLE lessons (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    position INT NOT NULL CHECK (position > 0),
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    UNIQUE (course_id, position),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at DATE NOT NULL DEFAULT (CURDATE()),
    progress INT NOT NULL DEFAULT 0,
    CONSTRAINT progression_valide CHECK (progress BETWEEN 0 AND 100),
    UNIQUE (user_id, course_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE RESTRICT
);
