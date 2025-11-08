<?php
session_start();
require_once __DIR__ . '/../../db/conexion.php';

if (!isset($_SESSION['id_usuario'])) {
    header("Location: ../../login.php");
    exit;
}

$id_usuario = $_SESSION['id_usuario'];
$id_mapa = isset($_GET['id_mapa']) ? (int)$_GET['id_mapa'] : 0;

$db = new Database();
$con = $db->conectar();

// Crear la sala al enviar formulario
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $sql = "INSERT INTO partidas (id_mapa, id_creador, jugadores_max, estado) VALUES (:mapa, :creador, 5, 'esperando')";
    $stmt = $con->prepare($sql);
    $stmt->execute([
        ':mapa' => $id_mapa,
        ':creador' => $id_usuario
    ]);

    $id_partida = $con->lastInsertId();
    header("Location: sala.php?id_partida=" . $id_partida);
    exit;
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Crear Sala</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark text-light">

<div class="container mt-5 text-center">
    <h3 class="text-warning mb-4">Crear Sala</h3>
    <form method="POST">
        <p>¿Deseas crear una sala para este mapa?</p>
        <button type="submit" class="btn btn-warning">Crear</button>
        <a href="mapas.php" class="btn btn-outline-light">Cancelar</a>
    </form>
</div>

</body>
</html>
