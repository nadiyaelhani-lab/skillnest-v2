USE skillnest;

INSERT INTO enrollments (user_id, course_id) VALUES (2, 1);
-- ERROR 1062 (23000) at line 3: Duplicate entry '2-1' for key 'enrollments.user_id'
-- Cet apprenant est déjà inscrit à ce cours.

INSERT INTO enrollments (user_id, course_id, progress) VALUES (3, 2, 120);
-- ERROR 3819 (HY000) at line 7: Check constraint 'progression_valide' is violated.
-- La progression doit être comprise entre 0 et 100.

DELETE FROM courses WHERE id = 1;
-- ERROR 1451 (23000) at line 11: Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`enrollments`, CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT)
-- On ne peut pas supprimer un cours qui a des inscrits.
