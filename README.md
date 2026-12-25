# SkillNest V2

SkillNest est un catalogue de cours en ligne. Un visiteur peut filtrer les cours publiés par catégorie, consulter les leçons dans l’ordre et créer un compte. Après connexion, sa session reste active pendant la navigation.

[Documentation du Sprint IV](docs/sprint-iv.md) · [Requêtes SQL](sql/queries.sql) · [Pull Requests](https://github.com/nadiyaelhani-lab/skillnest-v2/pulls?q=is%3Apr)

## Lancer le projet

Le projet utilise PHP 8.3 avec Apache et PDO, MySQL 8.4, HTML et Docker Compose. Installer Git et Docker avec Compose, puis démarrer Docker.

```sh
git clone https://github.com/nadiyaelhani-lab/skillnest-v2.git
cd skillnest-v2
docker compose up -d --build
```

Avec une archive ZIP, extraire le dossier et lancer uniquement la dernière commande depuis le dossier contenant `docker-compose.yml`. Attendre la fin de l’initialisation de MySQL puis ouvrir [le catalogue](http://localhost:8080/). Si le service est encore indisponible, vérifier `docker compose logs db` et recharger la page.

Au premier démarrage sur un volume vide, Docker charge [schema.sql](sql/schema.sql) puis [seed.sql](sql/seed.sql). La base contient 6 catégories, 25 cours dont 21 publiés, 9 utilisateurs, 18 leçons et 20 inscriptions. Le total de 25 vient des données de la V1. Pour arrêter les services en conservant les données, utiliser `docker compose down`.

## Comptes de test

Pour créer un apprenant, ouvrir [Créer un compte](http://localhost:8080/register.php) et choisir un mot de passe de huit caractères minimum.

Pour tester les deux rôles sur une **copie locale de démonstration**, ouvrir MySQL avec `docker compose exec db mysql -u student -p --default-character-set=utf8mb4 skillnest`. Utiliser le mot de passe local `skillnest_local` du fichier Compose. Exécuter une seule fois le bloc suivant. Il ajoute deux comptes aux neuf comptes initiaux sans changer leurs mots de passe.

```sql
insert into users (name, email, password, role) values
('Démo apprenant', 'eleve@example.test', '$2y$10$5dVGJbuUjv55fgbyIjDZmOJ61BEM24PPpO8F19.vkcvWQvRDjx8wu', 'apprenant'),
('Démo admin', 'admin@example.test', '$2y$10$5dVGJbuUjv55fgbyIjDZmOJ61BEM24PPpO8F19.vkcvWQvRDjx8wu', 'admin');
```

| Rôle | Email | Mot de passe de démonstration |
| --- | --- | --- |
| Apprenant | eleve@example.test | `DemoSprint4!` |
| Administrateur | admin@example.test | `DemoSprint4!` |

Ouvrir [Connexion](http://localhost:8080/login.php), se connecter, consulter un cours puis se déconnecter. Les deux rôles peuvent se connecter. L’espace administrateur et l’inscription à un cours figurent dans le diagramme cible et restent à développer.

## Diagrammes et captures

| Cas d’utilisation | Modèle relationnel |
| --- | --- |
| [![Acteurs et actions](docs/cas-utilisation.png)](docs/cas-utilisation.png) | [![Les cinq tables](docs/erd.png)](docs/erd.png) |

[Catalogue filtré](docs/catalogue.png) · [Cours HTML et ses trois leçons](docs/cours.png) · [Contraintes et erreurs MySQL](sql/errors.sql)

## Quel nombre d’inscrits utiliser ?

Le compteur `students_count` du brief s’appelle `enrolled` dans la V1. Il reste à 0 pour HTML alors que quatre lignes de `enrollments` correspondent à ce cours. Je retiens `count(e.id)` avec un `left join` pour compter les inscriptions réelles et afficher aussi les cours sans inscrit. Je supprimerais le compteur après migration pour éviter de conserver deux valeurs différentes pour la même information.

[Comparer les deux colonnes pour les 25 cours](docs/comparaison.png)

## Tests de sécurité

| Test sur la copie locale | Résultat observé |
| --- | --- |
| Connexion avec `' OR '1'='1` dans les deux champs, en envoyant le formulaire sans validation HTML pour vérifier le serveur | [Email ou mot de passe incorrect](docs/connexion-refusee.png) |
| Fiche de cours avec `id=1 OR 1=1` | [Cours introuvable](docs/cours-introuvable.png) |

La requête préparée de connexion traite l’email comme une valeur et PHP vérifie ensuite le mot de passe avec `password_verify`. Sur la fiche d’un cours, `FILTER_VALIDATE_INT` refuse l’identifiant invalide avant la requête SQL.
