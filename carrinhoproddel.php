<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);
if (!empty($dados) && isset($dados)){
    $id = $dados['id'];
    $deletartabela = deletarTabela('itenscarrinho', 'iditenscarrinho', $id);
    if ($deletartabela != "Vazio") {
        echo json_encode(['success' => true, 'message' => 'Produto deletado com sucesso']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Erro: Dados inviaveis']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Erro: Banco de dados']);
}
?>
