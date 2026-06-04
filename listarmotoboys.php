<table class="table">
    <thead>
        <tr>
            <th scope="col">#</th>
            <th scope="col">Nome</th>
            <th scope="col">Cpf</th>
            <th scope="col">email</th>
            <th scope="col">Status</th>
        </tr>
    </thead>
    <tbody>
        <?php
        $listaclientes = listarTabela('idusuario, nome, cpf, email, funcao, ativo', 'usuario', 'idusuario');
        if ($listaclientes != "Vazio") {
            foreach ($listaclientes as $itemcliente) {
                $id = $itemcliente->idusuario;
                $nome = $itemcliente->nome;
                $cpf = $itemcliente->cpf;
                $email = $itemcliente->email;
                $funcao = $itemcliente->funcao;
                $ativo = $itemcliente->ativo;
                if ($funcao == "M") {
        ?>
                    <tr>
                        <th scope="row"><?php echo $id ?></th>
                        <th scope="row"><?php echo $nome ?></th>
                        <th scope="row"><?php echo $cpf ?></th>
                        <th scope="row"><?php echo $email ?></th>
                        <th scope="row">
                            <?php
                            if ($ativo == "A") {
                                echo "Trabalhando";
                            } else {
                                echo "Fora de Trabalho";
                            }
                            ?>
                        </th>
                    </tr>
            <?php
                }
            }
        } else {
            ?>
            <h1>Sem Motoboys cadastrados</h1>
        <?php
        }
        ?>

    </tbody>
</table>
