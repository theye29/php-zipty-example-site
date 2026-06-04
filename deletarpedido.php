<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);
if (!empty($dados) && isset($dados)){
    $id = $dados['id'];
    $pedido = listarId("idpedidos, status", 'pedidos', 'idpedidos', $id);
    if ($pedido -> status == "P"){
        $deletartabela = deletarTabela('pedidos', 'idpedidos', $id);
        $deletarprodutos = deletarTabela('itempedidos', 'idpedidos', $id);
        if ($deletartabela != "Vazio" && $deletarprodutos != "Vazio") {
            echo json_encode(['success' => true, 'message' => 'Pedido deletado com sucesso']);
        } else {
            echo json_encode(['success' => false, 'message' => 'Erro: Dados inviaveis']);
        }
    } else {
        echo json_encode(['success' => false, 'message' => 'Erro: Pedido ja aceito.']);
    }
    
} else {
    echo json_encode(['success' => false, 'message' => 'Erro: Banco de dados']);
}
?>
