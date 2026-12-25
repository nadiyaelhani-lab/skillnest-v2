<?php
session_start();
require_once __DIR__ . '/config/database.php';

$nom = '';
$email = '';
$erreurs = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nom = trim(is_string($_POST['name'] ?? null) ? $_POST['name'] : '');
    $email = trim(is_string($_POST['email'] ?? null) ? $_POST['email'] : '');
    $mdp = trim(is_string($_POST['password'] ?? null) ? $_POST['password'] : '');

    // vérifier le nom, l’email et le mot de passe
    if ($nom === '' || mb_strlen($nom) > 100) {
        $erreurs[] = 'Le nom doit contenir entre 1 et 100 caractères.';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 150) {
        $erreurs[] = 'Adresse email invalide.';
    }
    if (mb_strlen($mdp) < 8) {
        $erreurs[] = 'Le mot de passe doit contenir au moins 8 caractères.';
    }

    // créer le compte avec un mot de passe haché
    if (!$erreurs) {
        try {
            $stmt = $pdo->prepare('insert into users (name, email, password) values (:nom, :email, :mdp)');
            $stmt->execute([
                'nom' => $nom,
                'email' => $email,
                'mdp' => password_hash($mdp, PASSWORD_DEFAULT)
            ]);
            header('Location: login.php');
            exit;
        } catch (PDOException $e) {
            if ($e->errorInfo[1] === 1062) {
                $erreurs[] = 'Cet email est déjà utilisé.';
            } else {
                $erreurs[] = 'Inscription indisponible, réessayez plus tard.';
            }
        }
    }
}

require_once __DIR__ . '/includes/header.php';
?>
<h1>Créer un compte</h1>
<?php foreach ($erreurs as $erreur): ?>
    <p role="alert"><?= htmlspecialchars($erreur) ?></p>
<?php endforeach; ?>

<form method="post">
    <p><label>Nom <input name="name" value="<?= htmlspecialchars($nom) ?>"></label></p>
    <p><label>Email <input type="email" name="email" value="<?= htmlspecialchars($email) ?>"></label></p>
    <p><label>Mot de passe <input type="password" name="password"></label></p>
    <button>Créer mon compte</button>
</form>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
