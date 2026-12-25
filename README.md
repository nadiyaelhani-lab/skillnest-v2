# SkillNest V2

## US 10 — Nombre d'inscrits

Dans la V1, le compteur appelé `students_count` dans le brief s'appelle `enrolled` dans la table `courses`.
Il ne se met pas à jour quand un apprenant s'inscrit.
Par exemple, pour le cours HTML, il affiche 0 alors que 4 apprenants sont inscrits.
Le bon résultat vient de `COUNT(e.id)` car il compte les inscriptions réelles dans `enrollments`, même quand il y en a zéro grâce au `LEFT JOIN`.
Je supprimerais la colonne `enrolled` et je calculerais le nombre à chaque affichage.

[Voir la comparaison](docs/comparaison.png)
