<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if ($_SERVER['REQUEST_METHOD'] == "POST") {
    if (!isset($_POST['idproduto'])) {
        header("Location: ini.php");
        exit();
    } else {
        $idproduto = $_POST['idproduto'];
        $listarproduto = listarId("idprodutos, nome, preco, foto, descricao, peso", "produtos", "idprodutos", $idproduto);
        if ($listarproduto === "Vazio") {
            header("Location: ini.php");
            exit();
        } else {
            $nomeprod = $listarproduto->nome;
            $precoprod = $listarproduto->preco;
            $fotoprod = $listarproduto->foto;
            $descprod = $listarproduto->descricao;
            $pesoprod = $listarproduto->peso;
            
            header("Location: paginaproduto.php?id=$idproduto");
            exit();
        }
    }
} else {
    header("Location: ini.php");
    exit();
}
?>