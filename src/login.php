<?php
session_start();
require_once __DIR__ . '/config/database.php';

$erreur = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim(is_string($_POST['email'] ?? null) ? $_POST['email'] : '');
    $mdp = trim(is_string($_POST['password'] ?? null) ? $_POST['password'] : '');

    // chercher le compte par email
    $stmt = $pdo->prepare('select id, password, role from users where email = :email');
    $stmt->execute(['email' => $email]);
    $user = $stmt->fetch();

    // vérifier le mot de passe et garder l’id et le rôle en session
    if ($user && password_verify($mdp, $user['password'])) {
        session_regenerate_id(true);
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['role'] = $user['role'];
        header('Location: index.php');
        exit;
    }

    $erreur = 'Email ou mot de passe incorrect.';
}

require_once __DIR__ . '/includes/header.php';
?>
<h1>Connexion</h1>
<?php if ($erreur): ?>
    <p role="alert"><?= htmlspecialchars($erreur) ?></p>
<?php endif; ?>

<form method="post">
    <p><label>Email <input type="email" name="email"></label></p>
    <p><label>Mot de passe <input type="password" name="password"></label></p>
    <button>Se connecter</button>
</form>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
