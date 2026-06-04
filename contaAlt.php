<?php

include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

if (!empty($dados) && isset($dados)) {

    $nome = $dados['nome'];
    $email = $dados['email'];
    $cpf = $dados['cpf'];
    $id = $_SESSION['idusuario'];
    $cartao = $dados['cartao'];
    $cvc = $dados['cvc'];
    $validade = $dados['validade'];
    $usuarios = "ok";
    
    $listarusuarios = listarTabela("idusuario, nome, email, cpf, funcao", "usuario", "idusuario");
    foreach ($listarusuarios as $usuario) {
        if ($nome == $usuario->nome) {
            if ($_SESSION['idusuario'] != $usuario->idusuario) {
                $usuarios = "Nome";
                break;
            }
        }
        if ($cpf == $usuario->cpf) {
            if (($_SESSION['idusuario'] != $usuario->idusuario) and (($_SESSION['funcao'] != "A") or ($usuario -> funcao == "A"))) {
                $usuarios = "Cpf";
                break;
            }
        }
        if ($email == $usuario->email) {
            if ($_SESSION['idusuario'] != $usuario->idusuario) {
                $usuarios = "Email";
                break;
            }
        }
    }

    if ($usuarios == "ok") {
        if (isset($_FILES['flImage']) && $_FILES['flImage']['error'] == UPLOAD_ERR_OK) {
            $fototmpnome = $_FILES['flImage']['tmp_name'];
            $fotonome = $_FILES['flImage']['name'];
            $uploaddir = 'img';
            $fotopath = $uploaddir . '/' . $fotonome;
            if (move_uploaded_file($fototmpnome, $fotopath)) {
                $foto = $fotonome;
            } else {
                echo json_encode(['sucess' => false, 'message' => 'Foto nao cadastrada']);
            }
        } else {
            $foto = $_SESSION['foto'];
        }

        $retornoUpdate = editarTabela("nome = '$nome', email = '$email', cpf = '$cpf', foto = '$foto', cartao = '$cartao', cvc = '$cvc', validade = '$validade'", "usuario", "idusuario", $id);

        if ($retornoUpdate) {

            $_SESSION['nome'] = $nome;
            $_SESSION['email'] = $email;
            $_SESSION['cartao'] = $cartao;
            $_SESSION['cvc'] = $cvc;
            $_SESSION['validade'] = $validade;
            if ($foto == "") {
                if ($_SESSION['funcao'] == "M") {
                    $_SESSION['foto'] = "fotomoto.png";
                } else {
                    $_SESSION['foto'] = "fotouser.png";
                }
            } else {
                $_SESSION['foto'] = $foto;
            }
            echo json_encode(['success' => true, 'message' => "Usuário alterado com sucesso"]);
        } else {
            echo json_encode(['success' => false, 'message' => "Usuário não alterado!"]);
        }
    } else {
        echo json_encode(['success' => false, 'message' => "$usuarios já usado"]);
    }
} else {
    echo json_encode(['sucess' => false, 'message' => 'Usuario não cadstrado, Erro no banco de dados']);
}
