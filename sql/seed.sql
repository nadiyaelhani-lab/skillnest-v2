set names utf8mb4;
-- ajouter les six catégories
insert into categories (name, description)
values
    ('Development', 'Web and software development'),
    ('Architecture', 'Software and system architecture'),
    ('Engineering', 'Engineering and technical skills'),
    ('Marketing', null),
    ('Data Analysis', 'Data analysis and visualization'),
    ('Management', 'Project and team management');

    
-- ajouter les cours avec des notes fictives pour tester le classement
insert into courses (
    title, description, instructor, level,
    language, duration, price, status,
    publication_date, category_id, note
)
values
('HTML', 'Building webpages structure', 'Meryem Chabbi', 'debutant', 'ar', 10, 0, 'publie', '2026-09-15', 1, 4.0),

('CSS', 'Styling web pages', 'Meryem Chabbi', 'debutant', 'fr', 12, 0, 'publie', '2026-09-20', 1, 4.2),

('JavaScript', 'Interactive web pages', 'Ahmed Alami', 'intermediaire', 'en', 25, 300, 'publie', '2026-10-01', 1, 4.9),

('PHP', 'Backend development', 'Ahmed Alami', 'intermediaire', 'fr', 30, 400, 'publie', '2026-10-05', 1, 4.1),

('React', 'Frontend development', 'Meryem Chabbi', 'avance', 'en', 35, 500, 'brouillon', null, 1, null),

('Software Architecture', 'Software design principles', 'Sara Amrani', 'avance', 'en', 30, 600, 'publie', '2026-09-12', 2, 4.6),

('UML', 'System modeling', 'Sara Amrani', 'debutant', 'fr', 10, 0, 'publie', '2026-10-10', 2, 3.8),

('Design Patterns', 'Reusable software solutions', 'Youssef Karim', 'avance', 'en', 20, 350, 'publie', '2026-11-01', 2, 4.5),

('Microservices', 'Distributed architecture', 'Youssef Karim', 'avance', 'fr', 40, 700, 'brouillon', null, 2, null),

('Network Engineering', 'Network fundamentals', 'Omar Bennani', 'debutant', 'ar', 15, 250, 'publie', '2026-09-18', 3, 3.9),

('Cloud Engineering', 'Cloud infrastructure', 'Omar Bennani', 'avance', 'en', 35, 600, 'publie', '2026-10-15', 3, 4.3),

('DevOps', 'Automation and deployment', 'Youssef Karim', 'intermediaire', 'fr', 30, 450, 'publie', '2026-11-05', 3, 4.4),

('Docker', 'Container management', 'Omar Bennani', 'intermediaire', 'en', 20, 300, 'publie', '2026-12-01', 3, 4.7),

('Digital Marketing', 'Marketing fundamentals', 'Salma Idrissi', 'debutant', 'ar', 10, 0, 'publie', '2026-09-25', 4, 4.0),

('SEO', 'Search engine optimization', 'Salma Idrissi', 'intermediaire', 'fr', 15, 200, 'publie', '2026-10-20', 4, 4.2),

('Social Media', 'Social media strategies', 'Salma Idrissi', 'debutant', 'en', 12, 150, 'publie', '2026-11-10', 4, 3.7),

('Content Marketing', 'Content creation strategies', 'Salma Idrissi', 'avance', 'ar', 25, 350, 'brouillon', null, 4, null),

('SQL', 'Database manipulation', 'Nadia Mansouri', 'debutant', 'fr', 15, 0, 'publie', '2026-09-10', 5, 5.0),

('Python', 'Programming for data analysis', 'Nadia Mansouri', 'intermediaire', 'en', 30, 400, 'publie', '2026-10-25', 5, 4.8),

('Power BI', 'Data visualization', 'Nadia Mansouri', 'intermediaire', 'fr', 20, 300, 'publie', '2026-11-15', 5, 4.1),

('Machine Learning', 'Predictive data models', 'Nadia Mansouri', 'avance', 'en', 45, 800, 'brouillon', null, 5, null),

('Project Management', 'Project planning', 'Hamza Fassi', 'debutant', 'ar', 15, 200, 'publie', '2026-09-30', 6, 4.2),

('Scrum', 'Agile project management', 'Hamza Fassi', 'intermediaire', 'fr', 20, 300, 'publie', '2026-10-30', 6, 4.4),

('Leadership', 'Team leadership skills', 'Hamza Fassi', 'avance', 'en', 25, 450, 'publie', '2026-11-20', 6, 4.3),

('Risk Management', 'Managing project risks', 'Hamza Fassi', 'avance', 'ar', 20, 350, 'publie', '2026-12-05', 6, null);

-- ajouter un admin et huit apprenants
insert into users (name, email, password, role)
values ('Admin', 'admin@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS', 'admin');

insert into users (name, email, password) values
('Salma', 'salma@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Karim', 'karim@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Lina', 'lina@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Yassine', 'yassine@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Amal', 'amal@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Omar', 'omar@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Sara', 'sara@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS'),
('Mehdi', 'mehdi@example.com', '$2y$10$Ya0VMkKQZJWbK1jwzEGGY.48TivFF1ckA0WatvZExWN2yzRBoQeLS');

-- ajouter trois leçons par cours pour six cours publiés
insert into lessons (course_id, title, position, duration_minutes) values
(1, 'Les balises', 1, 10),
(1, 'Les liens', 2, 15),
(1, 'Les images', 3, 10),
(2, 'Les couleurs', 1, 10),
(2, 'Les marges', 2, 12),
(2, 'Les bordures', 3, 8),
(3, 'Les variables', 1, 15),
(3, 'Les conditions', 2, 20),
(3, 'Les boucles', 3, 25),
(4, 'Afficher un texte', 1, 10),
(4, 'Les tableaux', 2, 20),
(4, 'Les formulaires', 3, 25),
(13, 'Les images Docker', 1, 10),
(13, 'Les conteneurs', 2, 15),
(13, 'Les volumes', 3, 20),
(18, 'Créer une table', 1, 15),
(18, 'Insérer des données', 2, 10),
(18, 'Filtrer les résultats', 3, 20);

-- ajouter vingt inscriptions
insert into enrollments (user_id, course_id, progress) values
(2, 1, 100), (2, 2, 75), (2, 3, 30), (2, 4, 10),
(3, 1, 80),
(4, 2, 50), (4, 3, 40), (4, 18, 20),
(5, 4, 10), (5, 13, 60),
(6, 1, 100), (6, 2, 90), (6, 4, 35), (6, 18, 15),
(7, 13, 50),
(8, 1, 75), (8, 3, 50), (8, 18, 25),
(9, 4, 0), (9, 18, 10);
