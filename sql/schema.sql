set names utf8mb4;
-- supprimer la base de démonstration si elle existe
drop database if exists skillnest;
-- créer la base skillnest
create database skillnest;
-- sélectionner la base
use skillnest;

-- créer les catégories du catalogue
create table categories (
    id int primary key auto_increment,
    name varchar(100) not null unique,
    description text null,
    created_at date default (current_date)
);

-- créer les cours et leur lien avec les catégories
create table courses (
    id int primary key auto_increment,
    title varchar(150) not null,
    description varchar(255) not null,
    instructor  varchar(100) not null,
    level enum ('debutant', 'intermediaire','avance') not null,
    language enum ('fr', 'ar', 'en') not null default 'fr',
    duration decimal (5,2) not null check (duration > 0),
    price decimal (10,2) not null default 0 check (price >= 0),
    note decimal (2,1)  null check (note >= 0 and note <= 5),
    enrolled int not null default 0 check (enrolled >= 0),
    status enum ('publie','brouillon') not null default 'brouillon',
    publication_date date null,
    category_id int not null,
    foreign key (category_id) references categories(id)
    on delete restrict
    on update cascade

);

-- créer la table des utilisateurs
create table users (
    id int primary key auto_increment,
    name varchar(100) not null,
    email varchar(150) not null,
    password varchar(255) not null,
    role enum('apprenant', 'admin') not null default 'apprenant',
    created_at timestamp default current_timestamp,
    constraint unique_email unique (email)
);

-- ranger les leçons de chaque cours par position
create table lessons (
    id int primary key auto_increment,
    course_id int not null,
    title varchar(150) not null,
    position int not null check (position > 0),
    duration_minutes int not null check (duration_minutes > 0),
    unique (course_id, position),
    foreign key (course_id) references courses(id) on delete cascade
);

-- enregistrer qui suit quel cours
create table enrollments (
    id int primary key auto_increment,
    user_id int not null,
    course_id int not null,
    enrolled_at date not null default (curdate()),
    progress int not null default 0,
    constraint progression_valide check (progress between 0 and 100),
    unique (user_id, course_id),
    foreign key (user_id) references users(id) on delete cascade,
    foreign key (course_id) references courses(id) on delete restrict
);
