<?php
// se connecter à mysql avec pdo
try {
    $pdo = new PDO('mysql:host=db;dbname=skillnest;charset=utf8mb4', 'student', 'skillnest_local', [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
    ]);
} catch (PDOException $e) {
    exit('Service indisponible, réessayez plus tard.');
}
