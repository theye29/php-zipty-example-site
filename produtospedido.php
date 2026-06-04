<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

$itemlista = [];

if (!empty($dados) && isset($dados)) {
    $idpedido = $dados['id'];
    $itenspedido = listarPorAlgo('idpedidos, idprodutos, quantidade', "itempedidos", "idpedidos", $idpedido);
    foreach($itenspedido as $itemproduto){
        $idproduto = $itemproduto -> idprodutos;
        $quantidade = $itemproduto -> quantidade;
        $produto = listarId("idprodutos, nome, preco, peso", "produtos", "idprodutos", $idproduto);
        $nome = $produto -> nome;
        $preco = $produto -> preco;
        $peso = $produto -> peso;
        $itemlista[] = [
            'nome' => $nome,
            'preco' => $preco * $quantidade,
            'peso' => $peso * $quantidade,
        ];
    }
    echo json_encode(['success' => true, 'lista' => $itemlista]);
} else {
    echo json_encode(['success' => false, 'message' => 'Produto nao cadastrado, Erro no banco de dados']);
}
