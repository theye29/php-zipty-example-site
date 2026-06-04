<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);



if (!empty($dados) && isset($dados)) {
    
    $nome = $dados['usuario'];
    $email = $dados['email'];
    $cpf = $dados['cpf'];
    $funcao = $dados['funcao'];
    $pass = $dados['senha'];
    $option = [
        'cost' => 12
    ];
    $senhahash = password_hash($pass, PASSWORD_BCRYPT, $option);

    if (isset($_FILES['foto']) && $_FILES['foto']['error'] == UPLOAD_ERR_OK) {
        $fototmpnome = $_FILES['foto']['tmp_name'];
        $fotonome = $_FILES['foto']['name'];
        $uploaddir = 'img';
        $fotopath = $uploaddir . '/' . $fotonome;

        if (move_uploaded_file($fototmpnome, $fotopath)) {
            $foto = $fotonome;
        } else {
            echo json_encode(['sucess' => false, 'message' => 'Foto nao cadastrada']);
        }
    } else {
        $foto = $dados['foto'];
    }

    if ((listarPorAlgo('idusuario, nome', 'usuario', 'nome', $nome) == "Vazio") && (listarPorAlgo('idusuario, email', 'usuario', 'email', $email) == "Vazio") ) {
        $retornoinsert = InsertSeteId('nome, senha, email, cpf, funcao, cadastro, foto', 'usuario', $nome, $senhahash, $email, $cpf, $funcao, DATATIMEATUAL, $foto);
        if ($retornoinsert != "Vazio"){
            echo json_encode(['success' => true, 'message' => 'Usuario cadastrado com sucesso']);
        } else {
            echo json_encode(['success' => false, 'message' => 'Usuario nao cadastrado, erro nos dados']);
        }
    } else {
        echo json_encode(['success' => false, 'message' => 'Usuario já existe']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Usuario nao cadstrado, Erro no banco de dados']);
}