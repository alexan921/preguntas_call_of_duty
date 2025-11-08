<?php
session_start();
require_once __DIR__ . '/../../db/conexion.php';

$pdo = Database::conectar();

// Obtener una pregunta aleatoria
$stmt = $pdo->query("SELECT * FROM preguntas_login ORDER BY RAND() LIMIT 1");
$preg = $stmt->fetch();
?>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Verificación antes de jugar</title>
<!-- Bootstrap -->
<link rel="stylesheet" href="../../assets/bootstrap/css/bootstrap.min.css">
<!-- Estilo Call of Duty -->
<link rel="stylesheet" href="../../assets/css/style3.css">
</head>
<body>

<div class="cod-bg">

    <div class="cod-card">

        <h3 class="cod-title text-center mb-3">AUTORIZACIÓN DE JUGADOR</h3>
        <p class="text-center mb-4">Demuestra tus conocimientos para entrar al campo de batalla.</p>

        <form action="verificar_respuesta.php" method="POST">
            <input type="hidden" name="id_pregunta" value="<?php echo $preg['id_pregunta']; ?>">

            <p class="mb-4 text-warning text-center"><strong><?php echo $preg['pregunta']; ?></strong></p>

            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="respuesta" value="1" required>
                <label class="form-check-label"><?php echo $preg['opcion1']; ?></label>
            </div>

            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="respuesta" value="2">
                <label class="form-check-label"><?php echo $preg['opcion2']; ?></label>
            </div>

            <div class="form-check mb-4">
                <input class="form-check-input" type="radio" name="respuesta" value="3">
                <label class="form-check-label"><?php echo $preg['opcion3']; ?></label>
            </div>

            <button type="submit" class="btn btn-cod w-100">Confirmar</button>
        </form>

    </div>
</div>

</body>
</html>
