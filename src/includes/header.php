<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>SkillNest</title>
</head>
<body>
<nav>
    <a href="/index.php">SkillNest · Catalogue</a>
    <?php if (isset($_SESSION['user_id'])): ?>
        <?php if ($_SESSION['role'] === 'apprenant'): ?>
            <a href="/my-courses.php">Mes cours</a>
        <?php elseif ($_SESSION['role'] === 'admin'): ?>
            <a href="/admin/course-form.php">Ajouter un cours</a>
        <?php endif; ?>
        <a href="/logout.php">Déconnexion</a>
    <?php else: ?>
        <a href="/register.php">Créer un compte</a>
        <a href="/login.php">Connexion</a>
    <?php endif; ?>
</nav>
<main>
