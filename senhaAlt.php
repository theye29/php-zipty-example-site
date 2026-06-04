<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {
    $id = $dados['id'];
    $senha = isset($dados["novaSenha"]) ? addslashes($dados["novaSenha"]) : '';
    $options = [
        'cost' => 12,
    ];
    $senhaHash = password_hash($senha, PASSWORD_BCRYPT, $options);

    $retornoUpdate = editarTabela("senha = '$senhaHash'", "usuario", "idusuario", $id);

    if ($retornoUpdate) {
        echo json_encode(['success' => true, 'message' => "Senha alterada com sucesso"]);
    } else {
        echo json_encode(['success' => false, 'message' => "Senha não alterada!"]);
    }
} else {
    echo json_encode(['sucess' => false, 'message' => 'Senha não cadstrada, Erro no banco de dados']);
}
