<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);

$enderecoFixo = 'Rua Ivo de Tassis, 120 - Nova JK, Gov. Valadares - MG, 35045-570';
function buscarEnderecos($address, $apiKey)
{
    $url = "https://maps.googleapis.com/maps/api/geocode/json?address=" . urlencode($address) . "&key=" . $apiKey;

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
    $response = curl_exec($ch);

    if ($response === false) {  
        error_log('Erro no CURL: ' . curl_error($ch));
        curl_close($ch);
        return null;
    }
    
    curl_close($ch);

    $data = json_decode($response, true);

    if (isset($data['results'][0])) {
        return $data;
    } else {
        return null;
    }
}

function tempoEstimado($origin, $destination, $apiKey)
{
    $url = "https://maps.googleapis.com/maps/api/directions/json?origin=" . urlencode($origin) . "&destination=" . urlencode($destination) . "&key=" . $apiKey;

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
    $response = curl_exec($ch);
    curl_close($ch);

    $data = json_decode($response, true);

    if (isset($data['routes'][0]['legs'][0]['duration'])) {
        return $data['routes'][0]['legs'][0]['duration']['text'];
    } else {
        return 'Não foi possível calcular o tempo estimado';
    }
}


if (!empty($dados) && isset($dados)) {
   
    $cep  = $dados['cep'];
    $numero = $dados['numero'];
    $precototal = $dados['precototal'];
    $tipocompra = $dados['tipocompra'];
    $enderecoCompleto = "{$numero} - {$cep}";
    $apiKey = APIKEY;
    if ($tipocompra == "C") {
        $cvc = $dados['cvccartao'];
        $validadecartao = $dados['validadecartao'];
        $numerocartao = $dados['numerocartao'];
    }
    
    $resultados = buscarEnderecos($enderecoCompleto, $apiKey);
    if (isset($resultados)) {
        if (count($resultados['results']) == 0) {
            echo json_encode(['success' => false, 'message' => 'O endereço fornecido é muito genérico Ou Não foi encontrado. Por favor, forneça mais detalhes.']);
            exit;
        }
        $temposEstimados = [];
        $temMaisDeUmEndereco = count($resultados['results']) > 1;

        if ($temMaisDeUmEndereco) { 
            foreach ($resultados['results'] as $localizacao) {
                $enderecoDestino = $localizacao['formatted_address'];
                $tempoEstimado = tempoEstimado($enderecoFixo, $enderecoDestino, $apiKey);
                $temposEstimados[] = [
                    'endereco' => $enderecoDestino,
                    'tempo_estimado' => $tempoEstimado
                ];
            }
            echo json_encode(['success' => true, "multiplo" => true, "enderecos" => $temposEstimados]);
            
        } else {
            $enderecoDestino = $resultados['results'][0]['formatted_address'];
            $tempoEstimado = tempoEstimado($enderecoFixo, $enderecoDestino, $apiKey);
            $pedidoadd = InsertCincoId("idusuario, endereco, total, formacompra, previsao", "pedidos", $_SESSION['idusuario'], $enderecoDestino . " " . $numero, $precototal, $tipocompra, $tempoEstimado);
            if ($pedidoadd != "Vazio"){
                    $ultimoid = listarPorAlgo("idpedidos, idusuario", "pedidos", "idusuario", $_SESSION['idusuario']);
                    foreach ($ultimoid as $item){
                        $idpedido = $item -> idpedidos; 
                    }
                    $carrinhoitems = listarPorAlgo("idprodutos, quantidade", "itenscarrinho", "idcarrinho", $_SESSION['idcarrinho']);
                    foreach($carrinhoitems as $itemcarrinho){
                        $idproduto = $itemcarrinho -> idprodutos;
                        $quantidade = $itemcarrinho -> quantidade;
                        $itenspedidosadd = InsertTresId("idpedidos, idprodutos, quantidade", "itempedidos", $idpedido, $idproduto, $quantidade);
                    }
                    if(isset($itenspedidosadd)){
                        $deletarcarrinho = deletarTabela("carrinho", "idcarrinho", $_SESSION['idcarrinho']);
                        $deletarcarrinho = deletarTabela("itenscarrinho", "idcarrinho", $_SESSION['idcarrinho']);
                        echo json_encode(['success' => true, 'message' => 'Pedido feito com successo! ']);
                    } else {
                        echo json_encode(['success' => false, 'message' => 'Carrinho não adicionado ao pedido.']);
                    }
            } else {
                echo json_encode(['success' => false, 'message' => 'Não foi possível realizar o pedido']);
            }
        }
    } else {
        echo json_encode(['success' => false, 'message' => 'Não foi possível encontrar o endereço']);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Usuario nao cadastrado, Erro no banco de dados']);
}
