<link rel="stylesheet" href="css/stylelist.css">
<table class="table">
    <thead>
        <tr>
            <th scope="col">Foto</th>
            <th scope="col">Nome</th>
            <th scope="col">Preço</th>
            <th scope="col">Peso</th>
            <th scope="col">Ação</th>
        </tr>
    </thead>
    <tbody>
        <br>
        <center>
            <button type="button" class="btncad" data-bs-toggle="modal" data-bs-target="#modaladdproduto">
                Cadastrar
            </button>
        </center>
        <hr>
        <?php
        $listaprods = listarTabela('idprodutos, nome, preco, descricao, foto, peso', 'produtos', 'nome');
        if ($listaprods != "Vazio") {
            foreach ($listaprods as $itemprod) {
                $id = $itemprod->idprodutos;
                $nomeprod = $itemprod->nome;
                $precoprod = $itemprod->preco;
                $descricaoprod = $itemprod->descricao;
                $fotoprod = $itemprod->foto;
                $pesoprod = $itemprod->peso;
        ?>
                <tr>
                    <th scope="row"><?php echo $fotoprod ?></th>
                    <th scope="row"><?php echo $nomeprod ?></th>
                    <th scope="row"><?php echo $precoprod ?></th>
                    <th scope="row"><?php echo (intval($pesoprod) / 1000) . "Kg" ?></th>
                    <th scope="row">
                        <button class="setting-btn" type="button" onclick="abrirModalProdutos(<?php echo $id ?>, '<?php echo $nomeprod ?>', '<?php echo $precoprod ?>', '<?php echo $descricaoprod ?>', '<?php echo $fotoprod ?>', '<?php echo $pesoprod ?>')">
                            <span class="bar bar1"></span>
                            <span class="bar bar2"></span>
                            <span class="bar bar1"></span>
                        </button>
                    </th>

                </tr>
        <?php
            }
        } else {
            echo 'Nenhum Produto Cadastrado!';
        }
        ?>

    </tbody>
</table>