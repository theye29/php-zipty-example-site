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
                    <th scope="col">Ver Mais:</th>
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
                    $nomemotoboy = listarId("idusuario, nome", "usuario", "idusuario", $motoboy);
                    if ($nomemotoboy != "Vazio") {
                        $nomemotoboy = $nomemotoboy->nome;
                    } else {
                        $nomemotoboy = "Aguardando";
                    }
                    $nomeusuario = listarId("idusuario, nome", "usuario", "idusuario", $iduser);
                    if ($nomeusuario != "Vazio") {
                        $nomeusuario = $nomeusuario->nome;
                    } else {
                        $nomeusuario = "Aguardando";
                    }
                    if ($status == "P" or $_SESSION['funcao'] == "A") {
                ?>
                        <tr>
                            <th scope="row"><?php echo $id ?></th>
                            <th scope="row"><?php echo $endereco ?></th>
                            <th scope="row"><?php echo $previsao ?></th>
                            <th scope="row">
                                <button class="setting-btn" onclick="abrirModalPedidoMotoboy(<?php echo $id ?>, '<?php echo $endereco ?>', '<?php echo $previsao ?>', <?php echo $pesototal ?>, '<?php echo $nomemotoboy ?>', '<?php echo $nomeusuario ?>')">
                                    <span class="bar bar1"></span>
                                    <span class="bar bar2"></span>
                                    <span class="bar bar1"></span>
                                </button>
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