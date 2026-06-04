<?php 
$cep = '35045-570';
$url = "https://viacep.com.br/ws/{$cep}/json/";
$response = file_get_contents($url);
$data = json_decode($response, true);
print_r($data);
?>