# Sprint IV — du catalogue à la session

[Retour au projet](../README.md) · [Schéma SQL](../sql/schema.sql) · [Les sept requêtes](../sql/queries.sql)

Prenons le cours HTML. Comment le retrouver dans le catalogue, afficher ses trois leçons et expliquer pourquoi il compte quatre inscrits ? Ce parcours relie les huit notions du sprint.

## 1. Cas d’utilisation

Un acteur représente un rôle. Un cas d’utilisation décrit ce que cette personne veut faire avec l’application. Le visiteur consulte le catalogue, filtre les cours et ouvre une fiche. L’apprenant peut aussi se connecter et se déconnecter.

Dans le [diagramme](cas-utilisation.png), le rectangle délimite SkillNest. Les liens vers « Se connecter » indiquent les actions qui demandent une authentification. L’apprenant peut s’inscrire et consulter ses cours. Seul l’administrateur peut ajouter un cours. Créer son compte crée uniquement une ligne dans `users`.

## 2. ERD et contraintes

L’[ERD](erd.png) décrit les données. La clé primaire `id` identifie une ligne. Une clé étrangère pointe vers une ligne d’une autre table. Chaque relation ci-dessous relie un parent à zéro, un ou plusieurs enfants. Les quatre clés étrangères sont obligatoires.

| Parent | Clé étrangère de l’enfant | Suppression du parent |
| --- | --- | --- |
| `categories.id` | `courses.category_id` | Refus si la catégorie contient des cours |
| `courses.id` | `lessons.course_id` | Suppression des leçons du cours |
| `users.id` | `enrollments.user_id` | Suppression des inscriptions de cet utilisateur |
| `courses.id` | `enrollments.course_id` | Refus si le cours a des inscrits |

Un apprenant peut suivre plusieurs cours et un cours peut accueillir plusieurs apprenants. La table `enrollments` transforme cette relation plusieurs-à-plusieurs en deux relations un-à-plusieurs. Elle porte la date et la progression propres à chaque inscription.

Le couple `(user_id, course_id)` est unique. Le couple `(course_id, position)` garantit un seul numéro de leçon par cours. La position et la durée d’une leçon sont positives. La progression va de 0 à 100. Le [fichier des erreurs](../sql/errors.sql) illustre les refus 1062 pour un doublon, 3819 pour une progression invalide et 1451 pour une suppression interdite.

## 3. Jointures et regroupements

Un `inner join` garde les lignes qui ont une correspondance. Le catalogue relie chaque cours publié à sa catégorie. Pour compter les inscrits, on veut garder aussi les cours qui n’en ont aucun.

```sql
select c.id, c.title, count(e.id) as inscrits
from courses c
left join enrollments e on e.course_id = c.id
group by c.id, c.title;
```

Le `left join` conserve React même sans inscription. Pour ce cours, `e.id` vaut `null` sur la ligne obtenue. `count(e.id)` donne donc 0 alors que `count(*)` compterait la ligne et donnerait 1. Le total attendu pour les 25 cours est de 20 inscriptions.

`where` filtre les lignes avant le regroupement. `having count(e.id) >= 2` filtre ensuite les groupes pour garder les apprenants inscrits à au moins deux cours. Pour additionner les minutes, `sum` calcule la durée et `coalesce` remplace un résultat nul par zéro.

## 4. Normalisation

La normalisation aide à éviter les répétitions et les mises à jour contradictoires.

- **Première forme normale** — chaque leçon occupe une ligne au lieu de stocker plusieurs titres dans un seul champ
- **Deuxième forme normale** — la progression dépend à la fois de l’apprenant et du cours. Elle appartient à leur inscription
- **Troisième forme normale** — le nom d’une catégorie dépend de la catégorie. Le cours garde seulement sa clé étrangère

Le [compteur hérité de la V1](comparaison.png) illustre un risque de redondance. Pour HTML, `courses.enrolled` affiche 0, mais `enrollments` contient quatre inscriptions. Recalculer le total évite de devoir modifier un compteur à chaque inscription ou suppression.

## 5. PDO

[database.php](../src/config/database.php) centralise la connexion. Dans Docker, `db` désigne le service MySQL. `utf8mb4` permet de conserver les accents. Les exceptions signalent les erreurs et `PDO::FETCH_ASSOC` permet de lire une colonne avec son nom.

La [fiche d’un cours](../src/course.php) cherche un seul cours publié avec `fetch()`. Si elle ne trouve rien, elle affiche « Cours introuvable ». Elle récupère ensuite toutes les leçons avec `fetchAll()` et les classe par position.

## 6. Formulaires

Le [filtre du catalogue](../src/index.php) utilise GET. La catégorie est visible dans l’URL et le lien peut être partagé. Le [formulaire de création de compte](../src/register.php) utilise POST pour envoyer les champs dans le corps de la requête.

PHP vérifie le nom, le format de l’email et la longueur du mot de passe. En cas d’erreur, la page conserve le nom et l’email avec `htmlspecialchars`, mais laisse le mot de passe vide. `password_hash` produit la valeur à stocker. La contrainte unique sur l’email protège aussi contre deux demandes simultanées.

## 7. Sessions

1. [login.php](../src/login.php) démarre la session avant tout affichage
2. PHP cherche l’utilisateur par email puis compare le mot de passe au hachage avec `password_verify`
3. Après validation, `session_regenerate_id(true)` renouvelle l’identifiant de session. PHP conserve l’identifiant de l’utilisateur et son rôle
4. L’[en-tête commun](../src/includes/header.php) affiche le lien adapté à la session
5. [logout.php](../src/logout.php) vide la session, la détruit et redirige vers le catalogue

Une session permet de reconnaître la personne connectée. Le serveur utilise ensuite son rôle pour décider quelles actions sont autorisées.

### Suivre une inscription

Le bouton de la fiche transmet uniquement l’identifiant du cours par POST. [enroll.php](../src/enroll.php) lit l’identifiant de l’apprenant dans la session et insère une ligne uniquement si le cours est publié. La contrainte unique bloque une deuxième inscription. Le code MySQL 1062 permet alors d’afficher un message clair.

[my-courses.php](../src/my-courses.php) relie les trois tables avec deux jointures et filtre sur l’utilisateur connecté. La page lit le message de session puis l’efface avec `unset`. Il apparaît donc une seule fois. [Voir le résultat](mes-cours.png).

### Réserver la création de cours à l’administrateur

Le lien apparaît dans la navigation de l’administrateur. Même en ouvrant directement [le formulaire](../src/admin/course-form.php), le serveur vérifie le rôle avant de lire les champs. Une redirection suivie de `exit` arrête le traitement pour un visiteur ou un apprenant.

Les catégories viennent de la base. Le serveur vérifie notamment que la catégorie existe, que la durée est positive et que le prix est positif ou nul. Si les valeurs sont valides, une requête préparée ajoute le cours et la page redirige vers le catalogue. [Voir le formulaire](ajout-cours.png).

## 8. Injection SQL

Une injection SQL devient possible quand une saisie est interprétée comme une partie de la requête. Les paramètres préparés séparent la commande SQL des valeurs fournies.

```php
$stmt = $pdo->prepare("select title from courses where id = :id and status = 'publie'");
$stmt->execute(['id' => $id]);
$cours = $stmt->fetch();
```

Dans la fiche du cours, la validation de l’entier intervient avant cet exemple. Dans le formulaire de connexion, une saisie incorrecte reçoit le même message pour un email inconnu et un mauvais mot de passe. Les [deux résultats de test](../README.md#tests-de-sécurité) concernent ces parcours précis. `htmlspecialchars` protège l’affichage HTML, tandis que les paramètres préparés protègent la requête SQL.
