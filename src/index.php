<?php
session_start();
require_once __DIR__ . '/config/database.php';

$categorie = filter_input(INPUT_GET, 'category_id', FILTER_VALIDATE_INT);
$categories = $pdo->query('select id, name from categories order by name')->fetchAll();

// afficher les cours publiés avec leur catégorie
$sql = "select c.id, c.title, c.instructor, c.price, cat.name AS categorie
        from courses c
        inner join categories cat on c.category_id = cat.id
        where c.status = 'publie'";

$params = [];
// filtrer les cours par catégorie
if ($categorie > 0) {
    $sql .= ' and c.category_id = :cat';
    $params['cat'] = $categorie;
}

$sql .= ' order by c.title';
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$cours = $stmt->fetchAll();

require_once __DIR__ . '/includes/header.php';
?>
<h1>Catalogue des cours</h1>
<form method="get">
    <label for="category_id">Catégorie</label>
    <select name="category_id" id="category_id">
        <option value="">Toutes</option>
        <?php foreach ($categories as $cat): ?>
            <option value="<?= $cat['id'] ?>" <?= $categorie == $cat['id'] ? 'selected' : '' ?>>
                <?= htmlspecialchars($cat['name']) ?>
            </option>
        <?php endforeach; ?>
    </select>
    <button>Filtrer</button>
</form>

<ul>
    <?php foreach ($cours as $c): ?>
        <li>
            <a href="course.php?id=<?= $c['id'] ?>"><?= htmlspecialchars($c['title']) ?></a>
            — <?= htmlspecialchars($c['categorie']) ?>
        </li>
    <?php endforeach; ?>
</ul>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
