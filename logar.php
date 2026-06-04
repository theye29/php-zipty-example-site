<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

if (!empty($dados) && isset($dados)){

    $email = $dados['email'];
    $pass = $dados['senha'];

    $validar = ValidarSenhaCriptografada('idusuario, nome, email, senha, foto, funcao, cartao, cvc, validade', 'usuario', 'senha', 'email', $pass, $email);
    if ($validar != null) {
        if ($validar == 'email'){
            echo json_encode(['success' => false, 'message' => "Usuario ou senha errado"]);
        }else if ($validar == 'senha'){
            echo json_encode(['success' => false, 'message' => "Usuario ou senha errado"]);
        } else {

            $_SESSION['idusuario'] = $validar -> idusuario;
            $_SESSION['nome'] = $validar -> nome;
            $_SESSION['email'] = $validar -> email;
            $_SESSION['cartao'] = $validar -> cartao;
            $_SESSION['cvc'] = $validar -> cvc;
            $_SESSION['validade'] = $validar -> validade;
            if ($validar->foto == ""){
                if ($validar -> funcao == "M"){
                    $_SESSION['foto'] = "fotomoto.png";
                } else {
                    $_SESSION['foto'] = "fotouser.png";
                }
            } else {
                $_SESSION['foto'] = $validar -> foto;
            }
            
            $_SESSION['funcao'] = $validar -> funcao;
            echo json_encode(['success' => true, 'message' => "Logado com sucesso"]);
        }
        
        
    } else {
        echo json_encode(['success' => false, 'message' => 'Usuário ou senha errado']);
    }
}
