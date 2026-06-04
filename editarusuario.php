<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

if (!empty($dados) && isset($dados)){
    $idusuario = $dados['idUsuario'];
    $funcaousuario = $dados['funcaoUsuario'];
    
    $listartabela = listarId('idusuario, funcao', 'usuario', 'idusuario', $idusuario);
    if ($listartabela -> funcao != $funcaousuario){
        $editartabela = editarTabela("funcao = '$funcaousuario'", 'usuario', 'idusuario', $idusuario);
        if ($editartabela != "Vazio"){
            echo json_encode(['success' => true, 'message' => 'Usuario editado com sucesso!']);
        } else {
            echo json_encode(['success' => false, 'message' => 'Erro: Dados inviaveis']);
        }
    } else {
        echo json_encode(['success' => false, 'message' => 'Usuario ja tem essa função']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Erro: Banco de dados']);
}
?>

