<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
?>
<hr>
<p>Coloque seu endereço abaixo:</p>
<div class="row">
    <div class="input-container">
        <input type="text" class="inputbrabo" id="enderecopix" name="endereco" required="required" disabled>
        <label for="input" class="label">Rua, Bairro e Estado</label>
        <div class="underline"></div>
    </div>
    <div class="input-container">
        <input type="text" class="inputbrabo" id="numeropix" name="numero" required="required">
        <label for="input" class="label">Número</label>
        <div class="underline"></div>
    </div>
    <div class="input-container">
        <input type="text" class="inputbrabo" id="cepcpix" name="cep" required="required">
        <label for="input" class="label">CEP</label>
        <div class="underline"></div>
    </div>
</div>
<hr>
<p>Total da compra:</p>
<div id="itemscarrinho">
    <?php
    $total = 0;
    foreach ($_SESSION['carrinho'] as $itemcarrinho) {
        $quantidade = $itemcarrinho['quantidade'];
        $nome = $itemcarrinho['nome'];
        $preco = $itemcarrinho['preco'];
        $total += $preco * $quantidade;
    ?>
        <div><?php echo $quantidade ?> , <?php echo $nome ?> ............ R$<?php echo $preco * $quantidade ?></div>
    <?php
    }
    ?>
</div>
<br><br>
<p id="total">Total do Pedido: R$ <?php echo $total ?></p>
<hr>
<center>
    <p>QR Code:</p>
    <div class="row-fluid">
        <img src="img/frame.png" alt="Pix Generator" height="150px" class="mb-4">
    </div>

    <p style="background-color: red; color: white;">Essa página fechará automaticamente após a realização do pagamento!</p>
</center>