use skillnest;

-- us 8 : afficher les cours publiés avec leur catégorie
select c.title, c.instructor, c.price, cat.name as categorie
from courses c
inner join categories cat on c.category_id = cat.id
where c.status = 'publie'
order by c.title;

-- us 8 : afficher les leçons d'un cours dans l'ordre
select c.title as cours, l.position, l.title as lecon, l.duration_minutes
from lessons l
inner join courses c on l.course_id = c.id
where l.course_id = 1
order by l.position;

-- us 8 : afficher les cours d'un apprenant et sa progression
select u.name, c.title, e.progress
from enrollments e
inner join users u on e.user_id = u.id
inner join courses c on e.course_id = c.id
where u.email = 'salma@example.com';

-- us 9 : compter les inscrits par cours, y compris les cours sans inscrit
select c.id, c.title, count(e.id) as inscrits
from courses c
left join enrollments e on c.id = e.course_id
group by c.id, c.title;

-- us 9 : calculer la durée totale des leçons de chaque cours
select c.id, c.title, coalesce(sum(l.duration_minutes), 0) as total_minutes
from courses c
left join lessons l on c.id = l.course_id
group by c.id, c.title;

-- us 9 : afficher les apprenants inscrits à au moins deux cours
select u.id, u.name, count(e.id) as nombre_cours
from users u
inner join enrollments e on u.id = e.user_id
where u.role = 'apprenant'
group by u.id, u.name
having count(e.id) >= 2;

-- us 10 : comparer le compteur de la v1 avec les inscriptions réelles
select c.id, c.title, c.enrolled as students_count, count(e.id) as inscrits
from courses c
left join enrollments e on c.id = e.course_id
group by c.id, c.title, c.enrolled
order by c.id;
