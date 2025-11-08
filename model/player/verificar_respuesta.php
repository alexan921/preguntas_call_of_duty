<?php
session_start();
require_once __DIR__ . '/../../db/conexion.php';

$pdo = Database::conectar();

$id = $_POST['id_pregunta'];
$respuesta = $_POST['respuesta'];

// Obtener la respuesta correcta
$stmt = $pdo->prepare("SELECT respuesta_correcta FROM preguntas_login WHERE id_pregunta = ?");
$stmt->execute([$id]);
$data = $stmt->fetch();

if ($respuesta == $data['respuesta_correcta']) {
    echo "<script>
    alert('✅ ¡Respuesta correcta! Ya puedes jugar.');
    window.location='lobby.php';
    </script>";
    exit;
} else {
    echo "<script>
    alert('❌ Respuesta incorrecta. Intenta nuevamente.');
    window.location='index_player.php';
    </script>";
    exit;
}
