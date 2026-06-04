<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

if (isset($dados)) {
    $idproduto = $dados['idProduto'];
    $nomeproduto = $dados['nome'];
    $precoproduto = $dados['preco'];
    $descproduto = $dados['desc'];
    $pesoproduto = $dados['peso'];
    if (isset($_FILES['foto'])) {
        $fototmpnome = $_FILES['foto']['tmp_name'];
        $fotonome = $_FILES['foto']['name'];
        $uploaddir = 'img/produtos';
        $fotopath = $uploaddir . '/' . $fotonome;

        if (move_uploaded_file($fototmpnome, $fotopath)) {
            $editarproduto = editarTabela("nome = '$nomeproduto', preco = '$precoproduto', descricao = '$descproduto', peso = '$pesoproduto', foto = '$fotonome'", "produtos", "idprodutos", $idproduto);
            if ($editarproduto != "Vazio") {
                echo json_encode(["success" => true, "message" => "Produto editado com sucesso!"]);
            } else {
                echo json_encode(["success" => false, "message" => "Produto nao editado"]);
            }
        } else {
            echo json_encode(['sucess' => false, 'message' => 'Foto nao cadastrada']);
        }
    } else {
        $editarproduto = editarTabela("nome = '$nomeproduto', preco = '$precoproduto', descricao = '$descproduto', peso = '$pesoproduto'", "produtos", "idprodutos", $idproduto);
        if ($editarproduto != "Vazio") {
            echo json_encode(["success" => true, "message" => "Produto editado com sucesso!"]);
        } else {
            echo json_encode(["success" => false, "message" => "Produto nao editado"]);
        }
    }
}
