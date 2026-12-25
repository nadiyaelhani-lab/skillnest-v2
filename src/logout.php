<?php
session_start();
// fermer la session et revenir au catalogue
$_SESSION = [];
session_destroy();
header('Location: index.php');
exit;
