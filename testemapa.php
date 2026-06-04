<?php

$apiKey = 'AIzaSyA_3oWtUouJ0JGQtL5C21KWgSgbpoM0OYU';

function getDirections($start, $end, $mode, $apiKey)
{
  $url = "https://maps.googleapis.com/maps/api/directions/json?origin=" . urlencode($start) . "&destination=" . urlencode($end) . "&mode=" . strtolower($mode) . "&key=" . $apiKey;

  $ch = curl_init();
  curl_setopt($ch, CURLOPT_URL, $url);
  curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
  $response = curl_exec($ch);
  curl_close($ch);

  return json_decode($response, true);
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
  $start = $_POST['start'];
  $end = $_POST['end'];
  $mode = $_POST['mode'];
  $directions = getDirections($start, $end, $mode, $apiKey);
} else {
  $start = 'Avenida Paulista, 1578, São Paulo, SP, 01310-200'; // Exemplo com CEP
  $end = 'Rio de Janeiro, RJ'; // Exemplo de destino
  $mode = 'DRIVING'; // Modo de locomoção
  $directions = [];
}
?>
<!DOCTYPE html>
<html>

<head>
  <title>Mapa e Informações de Rota</title>
  <style>
    #map {
      height: 500px;
      width: 100%;
    }

    #info {
      margin-top: 20px;
    }
  </style>
</head>

<body>

  <script>
    function initMap() {
      var directionsRenderer = new google.maps.DirectionsRenderer();
      var map = new google.maps.Map(document.getElementById("map"), {
        zoom: 7,
        center: {
          lat: -23.5505,
          lng: -46.6333
        }, // Centro inicial, se necessário
      });
      directionsRenderer.setMap(map);

      <?php if (!empty($directions) && isset($directions['routes'][0])) : ?>
        var directions = <?php echo json_encode($directions); ?>;
        var route = directions.routes[0];
        var leg = route.legs[0];

        var start = new google.maps.LatLng(leg.start_location.lat, leg.start_location.lng);
        var end = new google.maps.LatLng(leg.end_location.lat, leg.end_location.lng);

        var request = {
          origin: start,
          destination: end,
          travelMode: google.maps.TravelMode.<?php echo strtoupper($mode); ?>,
        };

        var directionsService = new google.maps.DirectionsService();
        directionsService.route(request, function(response, status) {
          if (status === 'OK') {
            directionsRenderer.setDirections(response);

            // Atualiza o DOM com informações do início e fim e duração
            document.getElementById('start-location').innerText = 'Início: ' + response.routes[0].legs[0].start_address;
            document.getElementById('end-location').innerText = 'Fim: ' + response.routes[0].legs[0].end_address;
            document.getElementById('duration').innerText = 'Tempo Estimado: ' + response.routes[0].legs[0].duration.text;
          } else {
            console.error('Erro ao obter a rota:', status);
          }
        });
      <?php endif; ?>
    }
  </script>
  <script src="https://maps.googleapis.com/maps/api/js?key=<?= $apiKey ?>&callback=initMap" async defer></script>
</body>

</html>

