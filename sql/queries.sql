USE skillnest;

-- US 8 : Afficher les cours publiés avec leur catégorie.
SELECT c.title, c.instructor, c.price, cat.name AS categorie
FROM courses c
INNER JOIN categories cat ON c.category_id = cat.id
WHERE c.status = 'publie'
ORDER BY c.title;

-- US 8 : Afficher les leçons d'un cours dans l'ordre.
SELECT c.title AS cours, l.position, l.title AS lecon, l.duration_minutes
FROM lessons l
INNER JOIN courses c ON l.course_id = c.id
WHERE l.course_id = 1
ORDER BY l.position;

-- US 8 : Afficher les cours d'un apprenant et sa progression.
SELECT u.name, c.title, e.progress
FROM enrollments e
INNER JOIN users u ON e.user_id = u.id
INNER JOIN courses c ON e.course_id = c.id
WHERE u.email = 'salma@example.com';

-- US 9 : Compter les inscrits par cours, y compris les cours sans inscrit.
SELECT c.id, c.title, COUNT(e.id) AS inscrits
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title;

-- US 9 : Calculer la durée totale des leçons de chaque cours.
SELECT c.id, c.title, COALESCE(SUM(l.duration_minutes), 0) AS total_minutes
FROM courses c
LEFT JOIN lessons l ON c.id = l.course_id
GROUP BY c.id, c.title;

-- US 9 : Afficher les apprenants inscrits à au moins deux cours.
SELECT u.id, u.name, COUNT(e.id) AS nombre_cours
FROM users u
INNER JOIN enrollments e ON u.id = e.user_id
WHERE u.role = 'apprenant'
GROUP BY u.id, u.name
HAVING COUNT(e.id) >= 2;

-- US 10 : Comparer le compteur de la V1 avec les inscriptions réelles.
SELECT c.id, c.title, c.enrolled AS students_count, COUNT(e.id) AS inscrits
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title, c.enrolled
ORDER BY c.id;
