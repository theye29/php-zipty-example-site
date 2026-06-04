<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
?>
<hr>
<p>Coloque seu endereço abaixo:</p>
<form action="#" method="POST" name="formulario_comprar_carrinho_cartao" id="formulario_comprar_carrinho_cartao">
<div class="input-container" >
            <input type="text" class="inputbrabo" id="enderecocartao" name="endereco" required="required" disabled>
            <label for="input" class="label">Rua, Bairro e Estado</label>
            <div class="underline"></div>
        </div>
        <div class="input-container">
            <input type="text" class="inputbrabo" id="numerocartao" name="numero" required="required">
            <label for="input" class="label">Número</label>
            <div class="underline"></div>
        </div>
        <div class="input-container">
            <input type="text" class="inputbrabo" id="cepcartao" name="cep" required="required">
            <label for="input" class="label">CEP</label>
            <div class="underline"></div>
        </div>
    <hr>
    <label for="algo">Cartão Cadastrado</label>
    <br><br>
    <div class="row">
        <center>
            <input required="required" id="numerocartaocartao" name="numerocartao" class="mb-2" type="text" placeholder="Número do Cartão" style="width: 70%;" value="<?php
                                                                                                                                                                        if (isset($_SESSION['cartao'])) {
                                                                                                                                                                            echo $_SESSION['cartao'];
                                                                                                                                                                        }
                                                                                                                                                                        ?>">
            <br>
            <input required="required" id="validadecartaocartao" name="validadecartao" class="mb-2" type="text" placeholder="Data de Validade" style="width: 70%;" value="<?php
                                                                                                                                                                            if (isset($_SESSION['validade'])) {
                                                                                                                                                                                echo $_SESSION['validade'];
                                                                                                                                                                            }
                                                                                                                                                                            ?>">
            <br>
            <input required="required" id="cvccartaocartao" name="cvccartao" class="mb-2" type="text" placeholder="CVC" style="width: 70%;" value="<?php
                                                                                                                                                    if (isset($_SESSION['cvc'])) {
                                                                                                                                                        echo $_SESSION['cvc'];
                                                                                                                                                    }
                                                                                                                                                    ?>">
        </center>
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
    <input type="hidden" id="precototalcartao" name="precototal" value="<?php echo $total ?>">
    <div class="modal-footer">
        <button type="button" class="buttonvolt" data-bs-dismiss="modal">
            <svg height="16" width="16" xmlns="http://www.w3.org/2000/svg" version="1.1" viewBox="0 0 1024 1024">
                <path d="M874.690416 495.52477c0 11.2973-9.168824 20.466124-20.466124 20.466124l-604.773963 0 188.083679 188.083679c7.992021 7.992021 7.992021 20.947078 0 28.939099-4.001127 3.990894-9.240455 5.996574-14.46955 5.996574-5.239328 0-10.478655-1.995447-14.479783-5.996574l-223.00912-223.00912c-3.837398-3.837398-5.996574-9.046027-5.996574-14.46955 0-5.433756 2.159176-10.632151 5.996574-14.46955l223.019353-223.029586c7.992021-7.992021 20.957311-7.992021 28.949332 0 7.992021 8.002254 7.992021 20.957311 0 28.949332l-188.073446 188.073446 604.753497 0C865.521592 475.058646 874.690416 484.217237 874.690416 495.52477z"></path>
            </svg>
            <span>Voltar</span>
        </button>

        <button type="submit" class="buttonfinfin" id="botaofinalizarcarrinho">
            <div class="svg-wrapper-1">
                <div class="svg-wrapper">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24">
                        <path fill="none" d="M0 0h24v24H0z"></path>
                        <path fill="currentColor" d="M1.946 9.315c-.522-.174-.527-.455.01-.634l19.087-6.362c.529-.176.832.12.684.638l-5.454 19.086c-.15.529-.455.547-.679.045L12 14l6-8-8 6-8.054-2.685z"></path>
                    </svg>
                </div>
            </div>
            <span>Enviar</span>
        </button>


    </div>
</form>