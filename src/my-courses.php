<?php
session_start();

if (!isset($_SESSION['user_id']) || $_SESSION['role'] !== 'apprenant') {
    header('Location: login.php');
    exit;
}

require_once __DIR__ . '/config/database.php';

// afficher les cours de l’apprenant et sa progression
$stmt = $pdo->prepare('select c.id, c.title, e.progress
                       from enrollments e
                       inner join users u on e.user_id = u.id
                       inner join courses c on e.course_id = c.id
                       where u.id = :user_id
                       order by c.title');
$stmt->execute(['user_id' => $_SESSION['user_id']]);
$cours = $stmt->fetchAll();

// afficher le message une seule fois
$message = $_SESSION['message'] ?? '';
unset($_SESSION['message']);

require_once __DIR__ . '/includes/header.php';
?>
<h1>Mes cours</h1>
<?php if ($message): ?>
    <p><?= htmlspecialchars($message) ?></p>
<?php endif; ?>

<?php if (!$cours): ?>
    <p>Vous ne suivez aucun cours.</p>
<?php endif; ?>
<ul>
    <?php foreach ($cours as $c): ?>
        <li>
            <a href="course.php?id=<?= $c['id'] ?>"><?= htmlspecialchars($c['title']) ?></a>
            — <?= $c['progress'] ?> %
        </li>
    <?php endforeach; ?>
</ul>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
