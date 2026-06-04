<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {

    $nome = $dados['nome'];
    $preco = $dados['preco'];
    $desc = $dados['desc'];
    $peso = $dados['peso'];
    if (isset($_FILES['foto']) && $_FILES['foto']['error'] == UPLOAD_ERR_OK) {
        $fototmpnome = $_FILES['foto']['tmp_name'];
        $fotonome = $_FILES['foto']['name'];
        $uploaddir = 'img/produtos';
        $fotopath = $uploaddir . '/' . $fotonome;

        if (move_uploaded_file($fototmpnome, $fotopath)) {
            $foto = $fotonome;
            $retornoinsert = InsertCincoId('nome, preco, descricao, peso, foto', 'produtos', $nome, $preco, $desc, $peso, $foto);
            if ($retornoinsert != "Vazio") {
                echo json_encode(['success' => true, 'message' => 'Produto cadastrado com sucesso']);
            } else {
                echo json_encode(['success' => false, 'message' => 'Produto nao cadastrado, erro nos dados']);
            }
        } else {
            echo json_encode(['success' => false, 'message' => 'Foto nao cadastrada']);
        }
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Produto nao cadastrado, Erro no banco de dados']);
}
