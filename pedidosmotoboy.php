<link rel="stylesheet" href="css/stylepedidosgerais.css">

<div class="card" style="margin-top: 14px;">
    <?php
    $listapedidosuser = listarTabela('idpedidos, idusuario, endereco, total, formacompra, status, idmotoboy, previsao, status', 'pedidos', 'idpedidos');
    if ($listapedidosuser != "Vazio") {
    ?>
        <table class="table">
            <thead>
                <tr>
                    <th scope="col">Numero do Pedido:</th>
                    <th scope="col">Endereço de Entrega:</th>
                    <th scope="col">Previsão de Rota:</th>
                    <th scope="col">Localizar no Mapa:</th>
                    <th scope="col">Finalizar Entrega:</th>
                </tr>
            </thead>
            <tbody>
                <?php
                foreach ($listapedidosuser as $itempedidosuser) {
                    $pesototal = 0;
                    $id = $itempedidosuser->idpedidos;
                    $iduser = $itempedidosuser->idusuario;
                    $motoboy = $itempedidosuser->idmotoboy;
                    $endereco = $itempedidosuser->endereco;
                    $previsao = $itempedidosuser->previsao;
                    $status = $itempedidosuser->status;
                    $listarprodutospedido = listarPorAlgo("idpedidos, quantidade, idprodutos", "itempedidos", "idpedidos", $id);
                    if ($listarprodutospedido != "Vazio") {
                        foreach ($listarprodutospedido as $itemprodutopedido) {
                            $listarproduto = listarId("peso, idprodutos", "produtos", "idprodutos", $itemprodutopedido->idprodutos);
                            $pesototal = ($listarproduto->peso * $itemprodutopedido->quantidade);
                        }
                    }
                    if ($status == "A" && $motoboy == $_SESSION['idusuario']) {
                ?>
                        <tr>
                            <th scope="row"><?php echo $id ?></th>
                            <th scope="row"><?php echo $endereco ?></th>
                            <th scope="row"><?php echo $previsao ?></th>
                            <th scope="row">
                                <button class="setting-btn" id="showMapBtn" onclick="abrirModalMapa('<?php echo $endereco ?>')">
                                    <span class="bar bar1"></span>
                                    <span class="bar bar2"></span>
                                    <span class="bar bar1"></span>
                                </button>
                            </th>
                            <style>
                                .container input {
                                    position: absolute;
                                    opacity: 0;
                                    cursor: pointer;
                                    height: 0;
                                    width: 0;
                                }

                                .container {
                                    display: block;
                                    position: relative;
                                    cursor: pointer;
                                    font-size: 1.5rem;
                                    user-select: none;
                                }

                                .checkmark {
                                    --clr: #0B6E4F;
                                    position: relative;
                                    top: 0;
                                    left: 0;
                                    height: 1.3em;
                                    width: 1.3em;
                                    background-color: #ccc;
                                    border-radius: 50%;
                                    transition: 300ms;
                                }

                                .container input:checked~.checkmark {
                                    background-color: var(--clr);
                                    border-radius: .5rem;
                                    animation: pulse 500ms ease-in-out;
                                }

                                .checkmark:after {
                                    content: "";
                                    position: absolute;
                                    display: none;
                                }

                                .container input:checked~.checkmark:after {
                                    display: block;
                                }

                                .container .checkmark:after {
                                    left: 0.45em;
                                    top: 0.25em;
                                    width: 0.25em;
                                    height: 0.5em;
                                    border: solid #E0E0E2;
                                    border-width: 0 0.15em 0.15em 0;
                                    transform: rotate(45deg);
                                }

                                @keyframes pulse {
                                    0% {
                                        box-shadow: 0 0 0 #0B6E4F90;
                                        rotate: 20deg;
                                    }

                                    50% {
                                        rotate: -20deg;
                                    }

                                    75% {
                                        box-shadow: 0 0 0 10px #0B6E4F60;
                                    }

                                    100% {
                                        box-shadow: 0 0 0 13px #0B6E4F30;
                                        rotate: 0;
                                    }
                                }
                            </style>
                            <th scope="row">
                                <label class="container">
                                    <input type="checkbox" onclick="abrirModalConfirmar(<?php echo $id ?>)">
                                    <div class="checkmark"></div>
                                </label>
                            </th>
                        </tr>
                <?php
                    }
                }
                ?>

            </tbody>
        </table>
    <?php
    } else {
    ?>
        <center>
            <h1>Sem Pedidos Feitos</h1>
        </center>
    <?php
    }
    ?>
</div>