<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {
    $idusuario = $_SESSION['idusuario'];
    $idpedido = $dados['idpedido'];
    $aceitarpedido = editarTabela("status = 'A', idmotoboy = $idusuario", "pedidos", "idpedidos", $idpedido);
    if ($aceitarpedido != "Vazio"){
        echo json_encode(['success' => true, 'message' => 'Pedido Aceito!']);
    }else {
        echo json_encode(['success' => false, 'message' => 'Nao foi possivel aceitar pedido']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Usuario nao cadastrado, Erro no banco de dados']);
}