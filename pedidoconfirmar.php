<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';


$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {

    $codigo = $dados['codigo'];
    $idpedido = $dados['idpedido'];
    $idusuario = $_SESSION['idusuario'];
    $listarusuario = listarId("idusuario, cpf", "usuario", "idusuario", $idusuario);
    $cpf = $listarusuario->cpf;
    $cpfSemPontos = str_replace('.', '', $cpf);

    $primeirosCincoDigitos = substr($cpfSemPontos, 0, 5);
    if ($codigo == $primeirosCincoDigitos) {
        $aceitarpedido = editarTabela("status = 'F'", "pedidos", "idpedidos", $idpedido);
        echo json_encode(['success' => true, 'message' => 'Codigo confirmado com sucesso']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Codigo errado.']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Codigo nao confirmado, Erro no banco de dados']);
}
