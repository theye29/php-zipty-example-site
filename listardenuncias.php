<link rel="stylesheet" href="css/styledenuncias.css">

<table class="table">
    <thead>
        <tr>
            <th scope="col">Número da Denuncia:</th>
            <th scope="col">Nome:</th>
            <th scope="col">Email</th>
            <th scope="col">Descrição da Denuncia:</th>
        </tr>
    </thead>
    <tbody>
        <?php
        $listadenuncias = listarTabela('iddenuncias, nome, email, denuncia', 'denuncias', 'iddenuncias   ');
        if ($listadenuncias != "Vazio") {
            foreach ($listadenuncias as $itemdenuncias) {
                $id = $itemdenuncias->iddenuncias;
                $nome = $itemdenuncias->nome;
                $email = $itemdenuncias->email;
                $denuncia = $itemdenuncias->denuncia;
        ?>
                <tr>
                    <th scope="row"><?php echo $id ?></th>
                    <th scope="row"><?php echo $nome ?></th>
                    <th scope="row"><?php echo $email ?></th>
                    <th scope="row"><?php echo $denuncia ?></th>

                </tr>
        <?php
            }
        }
        ?>

    </tbody>
</table>