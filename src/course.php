<?php
session_start();
require_once __DIR__ . '/config/database.php';

// chercher un cours publié
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
if (!$id) {
    exit('Cours introuvable');
}

$stmt = $pdo->prepare("select title, description, instructor from courses
                      where id = :id and status = 'publie'");
$stmt->execute(['id' => $id]);
$cours = $stmt->fetch();

if (!$cours) {
    exit('Cours introuvable');
}

// afficher les leçons du cours dans l’ordre
$stmt = $pdo->prepare('select title, duration_minutes from lessons
                       where course_id = :id order by position');
$stmt->execute(['id' => $id]);
$lecons = $stmt->fetchAll();

require_once __DIR__ . '/includes/header.php';
?>
<h1><?= htmlspecialchars($cours['title']) ?></h1>
<p>Par <?= htmlspecialchars($cours['instructor']) ?></p>
<p><?= htmlspecialchars($cours['description'] ?? '') ?></p>
<?php if (isset($_SESSION['user_id']) && $_SESSION['role'] === 'apprenant'): ?>
    <form method="post" action="enroll.php">
        <input type="hidden" name="course_id" value="<?= $id ?>">
        <button>S'inscrire</button>
    </form>
<?php endif; ?>
<h2>Leçons</h2>
<ol>
    <?php foreach ($lecons as $lecon): ?>
        <li><?= htmlspecialchars($lecon['title']) ?> (<?= $lecon['duration_minutes'] ?> min)</li>
    <?php endforeach; ?>
</ol>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
