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
