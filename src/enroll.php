<?php
session_start();

if (!isset($_SESSION['user_id']) || $_SESSION['role'] !== 'apprenant' || $_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: login.php');
    exit;
}

require_once __DIR__ . '/config/database.php';

$courseId = filter_input(INPUT_POST, 'course_id', FILTER_VALIDATE_INT);
if (!$courseId || $courseId < 1) {
    exit('Cours introuvable');
}

// inscrire l’apprenant connecté à un cours publié
try {
    $stmt = $pdo->prepare("insert into enrollments (user_id, course_id)
                          select :user_id, id from courses
                          where id = :course_id and status = 'publie'");
    $stmt->execute(['user_id' => $_SESSION['user_id'], 'course_id' => $courseId]);

    if ($stmt->rowCount() === 0) {
        exit('Cours introuvable');
    }
    $_SESSION['message'] = 'Inscription réussie';
} catch (PDOException $e) {
    if ($e->errorInfo[1] === 1062) {
        $_SESSION['message'] = 'Vous êtes déjà inscrit à ce cours';
    } else {
        exit('Inscription indisponible, réessayez plus tard');
    }
}

header('Location: my-courses.php');
exit;
