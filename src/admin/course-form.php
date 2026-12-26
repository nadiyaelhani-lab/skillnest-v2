<?php
session_start();

// vérifier le rôle avant d’afficher le formulaire
if (!isset($_SESSION['user_id']) || ($_SESSION['role'] ?? '') !== 'admin') {
    header('Location: ../login.php');
    exit;
}

require_once __DIR__ . '/../config/database.php';

$categories = $pdo->query('select id, name from categories order by name')->fetchAll();
$niveaux = ['debutant', 'intermediaire', 'avance'];
$langues = ['fr', 'ar', 'en'];
$statuts = ['brouillon', 'publie'];
$erreurs = [];

function champ($nom, $defaut = '') {
    $valeur = $_POST[$nom] ?? $defaut;
    return is_string($valeur) ? trim($valeur) : '';
}

$titre = champ('title');
$description = champ('description');
$formateur = champ('instructor');
$niveau = champ('level');
$langue = champ('language', 'fr');
$duree = champ('duration');
$prix = champ('price', '0');
$statut = champ('status', 'brouillon');
$categorie = champ('category_id');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // vérifier les champs du cours
    if ($titre === '' || mb_strlen($titre) > 150) {
        $erreurs[] = 'Le titre est obligatoire (150 caractères maximum)';
    }
    if (mb_strlen($description) > 255) {
        $erreurs[] = 'La description ne doit pas dépasser 255 caractères';
    }
    if ($formateur === '' || mb_strlen($formateur) > 100) {
        $erreurs[] = 'Le nom du formateur est obligatoire (100 caractères maximum)';
    }
    if (!in_array($niveau, $niveaux, true)) {
        $erreurs[] = 'Choisissez un niveau';
    }
    if (!in_array($langue, $langues, true)) {
        $erreurs[] = 'Choisissez une langue';
    }
    if (!in_array($statut, $statuts, true)) {
        $erreurs[] = 'Choisissez un statut';
    }
    if (!preg_match('/^[0-9]{1,3}([.][0-9]{1,2})?$/', $duree) || $duree <= 0) {
        $erreurs[] = 'La durée doit être comprise entre 0,01 et 999,99 heures';
    }
    if (!preg_match('/^[0-9]{1,8}([.][0-9]{1,2})?$/', $prix)) {
        $erreurs[] = 'Le prix doit être positif ou nul avec deux décimales maximum';
    }
    if (!ctype_digit($categorie) || !in_array($categorie, array_column($categories, 'id'))) {
        $erreurs[] = 'Choisissez une catégorie';
    }

    if (!$erreurs) {
        $date = $statut === 'publie' ? date('Y-m-d') : null;
        $stmt = $pdo->prepare('insert into courses
            (title, description, instructor, level, language, duration, price, status, publication_date, category_id)
            values (:titre, :description, :formateur, :niveau, :langue, :duree, :prix, :statut, :date, :categorie)');
        $stmt->execute([
            'titre' => $titre,
            'description' => $description,
            'formateur' => $formateur,
            'niveau' => $niveau,
            'langue' => $langue,
            'duree' => $duree,
            'prix' => $prix,
            'statut' => $statut,
            'date' => $date,
            'categorie' => $categorie
        ]);
        header('Location: ../index.php');
        exit;
    }
}

require_once __DIR__ . '/../includes/header.php';
?>
<h1>Ajouter un cours</h1>
<?php foreach ($erreurs as $erreur): ?>
    <p role="alert"><?= htmlspecialchars($erreur) ?></p>
<?php endforeach; ?>

<form method="post">
    <p><label>Titre <input name="title" maxlength="150" required value="<?= htmlspecialchars($titre) ?>"></label></p>
    <p><label>Description <textarea name="description" maxlength="255"><?= htmlspecialchars($description) ?></textarea></label></p>
    <p><label>Formateur <input name="instructor" maxlength="100" required value="<?= htmlspecialchars($formateur) ?>"></label></p>
    <p><label>Catégorie
        <select name="category_id" required>
            <option value="">Choisir une catégorie</option>
            <?php foreach ($categories as $cat): ?>
                <option value="<?= $cat['id'] ?>" <?= $categorie == $cat['id'] ? 'selected' : '' ?>>
                    <?= htmlspecialchars($cat['name']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </label></p>
    <p><label>Niveau
        <select name="level" required>
            <option value="">Choisir un niveau</option>
            <?php foreach ($niveaux as $n): ?>
                <option value="<?= $n ?>" <?= $niveau === $n ? 'selected' : '' ?>><?= $n ?></option>
            <?php endforeach; ?>
        </select>
    </label></p>
    <p><label>Langue
        <select name="language">
            <?php foreach ($langues as $l): ?>
                <option value="<?= $l ?>" <?= $langue === $l ? 'selected' : '' ?>><?= $l ?></option>
            <?php endforeach; ?>
        </select>
    </label></p>
    <p><label>Durée en heures <input type="number" name="duration" min="0.01" max="999.99" step="0.01" required value="<?= htmlspecialchars($duree) ?>"></label></p>
    <p><label>Prix <input type="number" name="price" min="0" max="99999999.99" step="0.01" required value="<?= htmlspecialchars($prix) ?>"></label></p>
    <p><label>Statut
        <select name="status">
            <?php foreach ($statuts as $s): ?>
                <option value="<?= $s ?>" <?= $statut === $s ? 'selected' : '' ?>><?= $s ?></option>
            <?php endforeach; ?>
        </select>
    </label></p>
    <button>Ajouter le cours</button>
</form>
<?php require_once __DIR__ . '/../includes/footer.php'; ?>
