<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);


if (!empty($dados) && isset($dados)) {

    $ceporigem = $dados['addceporigem'];
    $cepdestino = $dados['addcepdestino'];
    $valor = $dados['addvalor'];
    $idusuario = $dados['addusuario'];
    $ceporigem = str_replace($ceporigem[4], $ceporigem[4] . '-', $ceporigem);
    $cepdestino = str_replace($cepdestino[4], $cepdestino[4] . '-', $cepdestino);

    $api_key = "AIzaSyA_3oWtUouJ0JGQtL5C21KWgSgbpoM0OYU";

    function coordenadas($cep)
    {
        $cep_formatado = preg_replace('/[^0-9]/', '', $cep); // Remove caracteres não numéricos do CEP

        $url = "https://viacep.com.br/ws/{$cep_formatado}/json/";

        try {
            $response = @file_get_contents($url);

            if ($response === false) {
                throw new Exception("Falha ao acessar o ViaCEP");
            }

            $endereco = json_decode($response, true);

            if (isset($endereco['erro'])) {
                throw new Exception("CEP não encontrado");
            }
            return $endereco;
        } catch (Exception $e) {
            return ["cep" => false, "logradouro" => "Erro na função coordenadas(): " . $e->getMessage()];
        }
    }

    function geocodificarEndereco($endereco_completo, $api_key)
    {
        $endereco_completo = urlencode($endereco_completo);

        $geocode_url = "https://maps.googleapis.com/maps/api/geocode/json?address={$endereco_completo}&key={$api_key}";


        $response = file_get_contents($geocode_url);
        $data = json_decode($response, true);

        if ($data['status'] == 'OK') {
            $latitude = $data['results'][0]['geometry']['location']['lat'];
            $longitude = $data['results'][0]['geometry']['location']['lng'];
            return [$latitude, $longitude];
        } else {
            return [null, null];
        }
    }

    $localorigem = coordenadas($ceporigem);
    if ($localorigem['cep'] == false) {
        echo json_encode(["success" => false, 'message' => "Erro na origem: " . $localorigem['logradouro']]);
    } else {
        $endereco_origem = "{$localorigem['logradouro']}, {$localorigem['complemento']}, {$localorigem['bairro']}, {$localorigem['localidade']}, {$localorigem['uf']}";
        $origem = geocodificarEndereco($endereco_origem, $api_key);
        if ($origem[0] == null) {
            echo json_encode(["success" => false, 'message' => "Erro na origem: Endereço não encontrado pelo Google"]);
        } else {
            $localdestino = coordenadas($cepdestino);
            if ($localdestino['cep'] === false) {
                echo json_encode(["success" => false, 'message' => "Erro no destino: " . $localdestino['logradouro']]);
            } else {
                $endereco_destino = "{$localdestino['logradouro']}, {$localdestino['complemento']}, {$localdestino['bairro']}, {$localdestino['localidade']}, {$localdestino['uf']}";
                $destino = geocodificarEndereco($endereco_destino, $api_key);
                if ($destino[0] == null) {
                    echo json_encode(["success" => false, 'message' => "Erro no destino: Endereço não encontrado pelo Google"]);
                } else {
                    $origem_coords = implode(",", $origem);
                    $destino_coords = implode(",", $destino);

                    $url = "https://maps.googleapis.com/maps/api/distancematrix/json?origins={$origem_coords}&destinations={$destino_coords}&key={$api_key}";

                    $ch = curl_init();
                    curl_setopt($ch, CURLOPT_URL, $url);
                    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
                    $response = curl_exec($ch);
                    curl_close($ch);

                    $result = json_decode($response, true);
                    if ($result['status'] == "OK") {
                        $distance = intval($result['rows'][0]['elements'][0]['distance']['value']);
                        $duration = intval($result['rows'][0]['elements'][0]['duration']['value']);
                        $valor = intval($valor);
                        $valor = $valor + (intval($distance / 1000)) + (intval($duration / 60));

                        $retornoinsert = InsertCincoId('idusuario, idmotoboy, inicio, previsao, valor', 'pedido', $idusuario, 1, date('H:i:s'), gmdate("H:i:s", time() - strtotime("today") + $duration), $valor);

                        if ($retornoinsert != "Vazio") {
                            echo json_encode(["success" => true, 'message' => "Pedido feito com sucesso no bairro " . $localorigem['bairro'] . " " . $localdestino['bairro']]);
                        } else {
                            echo json_encode(["success" => false, 'message' => "Erro ao inserir pedido no banco de dados"]);
                        }
                    } else {
                        echo json_encode(["success" => false, 'message' => "Erro: " . $result['status']]);
                    }
                }
            }
        }
    }
}