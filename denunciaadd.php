<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {
    $nome = $dados['nome'];
    $email = $dados['email'];
    $texto = $dados['texto'];
    $fazerdenuncia = InsertTresId("nome, email, denuncia", "denuncias", $nome, $email, $texto);
    if ($fazerdenuncia != "Vazio"){
        echo json_encode(['success' => true, 'message' => 'Denuncia feita com sucesso']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Denuncia nao feita, Erro nos dados']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Denuncia nao feita, Erro: BD']);
}