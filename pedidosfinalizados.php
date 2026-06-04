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
                    <th scope="col">Total do Pedido:</th>
                    <th scope="col">Meus Ganhos:</th>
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
                    $total = $itempedidosuser->total;
                    $listarprodutospedido = listarPorAlgo("idpedidos, quantidade, idprodutos", "itempedidos", "idpedidos", $id);
                    if ($listarprodutospedido != "Vazio") {
                        foreach ($listarprodutospedido as $itemprodutopedido) {
                            $listarproduto = listarId("peso, idprodutos", "produtos", "idprodutos", $itemprodutopedido->idprodutos);
                            $pesototal = ($listarproduto->peso * $itemprodutopedido->quantidade);
                        }
                    }
                    if ($status == "F" && $motoboy == $_SESSION['idusuario']) {
                ?>
                        <tr>
                            <th scope="row"><?php echo $id ?></th>
                            <th scope="row"><?php echo $endereco ?></th>
                            <th scope="row">R$ <?php echo $total ?></th>
                            <th scope="row">R$ <?php echo $total / 200 ?></th>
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