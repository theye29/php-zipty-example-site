<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {

    $numero = $dados['num'];
    $id = $dados['id'];
    if ($numero < 1){
        $editartabela = "Vazio";
    } else {
        $editartabela = editarTabela("quantidade = $numero", 'itenscarrinho', 'iditenscarrinho', $id);
    }
    
    if ($editartabela == "Vazio"){
        echo json_encode(['success' => false, 'message' => 'Erro nos dados']);
    } else {
        echo json_encode(['success' => true, 'message' => 'Certo', 'numero' => $numero]);

    }
} else {
    echo json_encode(['success' => false, 'message' => 'Erro no banco de dados']);
}
