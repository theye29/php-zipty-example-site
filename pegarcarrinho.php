<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

$items = [];

try {
    $listarcarrinho = listarPorAlgo('iditenscarrinho, idprodutos, quantidade', 'itenscarrinho', 'idcarrinho', $_SESSION['idcarrinho']);
    
    foreach ($listarcarrinho as $itemcarrinho){
        $listarproduto = listarId("idprodutos, nome, preco, descricao, foto, peso", 'produtos', "idprodutos", $itemcarrinho->idprodutos);
        $items[] = [
            'quantidade' => $itemcarrinho->quantidade,
            'nome' => $listarproduto->nome,
            'preco' => $listarproduto->preco,
            'peso' => $listarproduto->peso
        ];
    }

    header('Content-Type: application/json');
    $_SESSION['carrinho'] =  $items;
    echo json_encode(['success' => true, "message" => "carrinho atualizado com sucesso"]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => 'Erro ao processar a solicitação']);
}
?>
