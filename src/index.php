<?php
require_once __DIR__ . '/config/database.php';

$resultat = $pdo->query('SELECT COUNT(*) FROM courses');
echo $resultat->fetchColumn();
