<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

if (!empty($dados) && isset($dados)) {
    
    $idestado = $dados['idcontrole'];

    $listarativo = listarId('idusuario, ativo', 'usuario', 'idusuario', $idestado);
    if ($listarativo != "Vazio") {
        if ($listarativo->ativo == "A") {
            $editarativo = editarTabela("ativo = 'D'", 'usuario', 'idusuario', $idestado);
            if ($editarativo != "Vazio") {
                echo json_encode(['success' => true, "message" => "Até a próxima e tenha um bom descanço!"]);
            } else {
                echo json_encode(['success' => false, "message" => "Erro ao desativar"]);
            }
        } else {
            $editarativo = editarTabela("ativo = 'A'", 'usuario', 'idusuario', $idestado);
            if ($editarativo != "Vazio") {
                echo json_encode(['success' => true, "message" => "Tenha cuidado e um Bom trabalho!"]);
            } else {
                echo json_encode(['success' => false, "message" => "Erro ao começar o Trabalho"]);
            }
        }
    } else {
        echo json_encode(['success' => false, "message" => "Motoboy nao encontrado"]);
    }
} else {
    echo json_encode(['success' => false, "message" => "Banco de dados nao encontrado"]);
}
