<?php
$apiKey = 'AIzaSyA_3oWtUouJ0JGQtL5C21KWgSgbpoM0OYU';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $enderecoA = isset($_POST['endereco']) ? $_POST['endereco'] : '';
    $enderecoB = 'Rua Ivo de Tassis, 120 - Nova JK, Gov. Valadares - MG, 35045-570'; // Endereço fixo B

    if (empty($enderecoA)) {
        echo json_encode(['success' => false, 'message' => 'Endereço A não fornecido']);
        exit();
    }

    // Obter coordenadas do ponto A
    $geocodeUrlA = 'https://maps.googleapis.com/maps/api/geocode/json?address=' . urlencode($enderecoA) . '&key=' . $apiKey;
    $geocodeResponseA = file_get_contents($geocodeUrlA);
    $geocodeDataA = json_decode($geocodeResponseA, true);

    // Obter coordenadas do ponto B
    $geocodeUrlB = 'https://maps.googleapis.com/maps/api/geocode/json?address=' . urlencode($enderecoB) . '&key=' . $apiKey;
    $geocodeResponseB = file_get_contents($geocodeUrlB);
    $geocodeDataB = json_decode($geocodeResponseB, true);

    if ($geocodeDataA['status'] === 'OK' && $geocodeDataB['status'] === 'OK') {
        $locationA = $geocodeDataA['results'][0]['geometry']['location'];
        $latA = $locationA['lat'];
        $lngA = $locationA['lng'];

        $locationB = $geocodeDataB['results'][0]['geometry']['location'];
        $latB = $locationB['lat'];
        $lngB = $locationB['lng'];

        // Obter rota entre A e B
        $directionsUrl = 'https://maps.googleapis.com/maps/api/directions/json?origin=' . urlencode($enderecoA) . '&destination=' . urlencode($enderecoB) . '&key=' . $apiKey;
        $directionsResponse = file_get_contents($directionsUrl);
        $directionsData = json_decode($directionsResponse, true);

        if ($directionsData['status'] === 'OK') {
            $steps = $directionsData['routes'][0]['overview_polyline']['points'];
            $mapUrl = "https://maps.googleapis.com/maps/api/staticmap?size=465x400&path=enc:$steps&key={$apiKey}";

            echo json_encode(['success' => true, 'mapUrl' => $mapUrl]);
        } else {
            echo json_encode(['success' => false, 'message' => 'Não foi possível obter a rota']);
        }
    } else {
        echo json_encode(['success' => false, 'message' => 'Não foi possível obter as coordenadas']);
    }
}
?>