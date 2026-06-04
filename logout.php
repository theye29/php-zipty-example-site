<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if ($_SESSION['funcao'] == "M") {
    $listarativo = listarId('idusuario, ativo', 'usuario', 'idusuario', $_SESSION['idusuario']);
    if ($listarativo->ativo == "A") {
        $editarativo = editarTabela("ativo = 'D'", 'usuario', 'idusuario', $_SESSION['idusuario']);
        
    }
}
$_SESSION = array();

if (session_id() != "" || isset($_COOKIE[session_name()])) {
    setcookie(session_name(), '', time() - 3600, '/');
}
session_destroy();

header("Location: index.php");
exit();
