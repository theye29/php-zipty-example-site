<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

function listTable($campos, $tabela, $order) {
    $conn = conectar();
    try {
        $conn->beginTransaction();
        $sqlLista = $conn->prepare("SELECT $campos FROM $tabela ORDER BY $order ");
        //        $sqlLista->bindValue(1, $campoParametro, PDO::PARAM_INT);
        $sqlLista->execute();
        $conn->commit();
        if ($sqlLista->rowCount() > 0) {
            return $sqlLista->fetchAll(PDO::FETCH_OBJ);
        } else {
            return 'Vazio';
        };
    } catch (PDOException $e) {
        $conn->rollback();
        return 'Vazio';
        
    };
    $conn = 'Vazio';
}

$listaclientes = listTable('idusuario, nome, cpf, email, funcao, ativo', 'usuario', 'idusuario');
$data = array();

if ($listaclientes != "Vazio") {
    foreach ($listaclientes as $itemcliente) {
        if ($itemcliente->funcao == "M") {
            $data[] = array(
                'id' => $itemcliente->idusuario,
                'nome' => $itemcliente->nome,
                'cpf' => $itemcliente->cpf,
                'email' => $itemcliente->email,
                'ativo' => $itemcliente->ativo
            );
        }
    }
}

header('Content-Type: application/json');
echo json_encode($data);
?>
