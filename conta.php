<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

$o = $_SESSION["idusuario"];

?>
<!doctype html>
<html lang="pt-br">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Minha conta</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link href="./css/conta.css" rel="stylesheet">
</head>
<br><br>
<center>
    <form action="ini.php">
        <button class="button-voltar">
            <span>Voltar</span>
        </button>
    </form>
</center>

<body>
    <div class="container-fluid">
        <br><br>
        <form method="post" id="salvei">
            <div class="row mt-5">
                <?php
                $rece = listarId('idusuario, nome, cpf, email, senha, cadastro, alteracao, funcao, foto, ativo, cartao, cvc, validade', 'usuario', "idusuario", $o);
                if ($rece != 'Vazio') {
                    $nome = $rece->nome;
                    $cpf = $rece->cpf;
                    $email = $rece->email;
                    $foto = $rece->foto;
                    $funcao = $rece->funcao;
                    $cartao = $rece->cartao;
                    $cvc = $rece->cvc;
                    $validade = $rece->validade;
                ?>
                    <div class="col-md-3">
                        <div class="cardoso text-center" style="margin-left: 20%;">
                            <label for="exampleFormControlInput1" class="form-label text-white namezinho">Foto</label>
                            <br>
                            <img id="imgPhoto" src="./img/<?php echo $_SESSION['foto']; ?>" class="card-img" alt="Selecione uma imagem" style="width: 300px; height: 300px; border-radius: 10px; margin-top:2%;">
                            <br>
                            <br>
                            <a class="namez" id="imgPhota" type="button">Alterar foto</a>
                            <input type="file" class="filf" id="flImage" accept="image/*">
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="row">
                            <div class="alert alert-danger" role="alert" id="erromsg" style="display:none;">
                            </div>
                            <div class="col-6">
                                <div class="card cardoso">
                                    <input name="id" id="id" type="hidden" value="<?php echo $_SESSION["idusuario"] ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;">
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">Nome:</label>
                                        <input name="nome" id="nome" type="text" value="<?php echo $nome ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;">
                                    </div>
                                    <br>
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">CPF:</label>
                                        <input name="cpf" id="cpf" type="text" value="<?php echo $cpf ?>" onkeyup="formatarCPF(this)" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;" required="required">
                                    </div>
                                    <br>
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">E-mail:</label>
                                        <input name="email" id="email" type="email" value="<?php echo $email ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;">
                                    </div>
                                    <br>
                                    <button type="submit" class="btn btn-primary btn-lg namezi">Salvar alterações</button>

                                </div>
                            </div>
                            <div class="col-6">
                                <div class="card cardoso">
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">Cartão Cadastrado:</label>
                                        <input name="cartao" id="cartao" type="text" value="<?php echo $cartao ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;" onkeyup="formatarCartao(this)">
                                    </div>
                                    <br>
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">CVC:</label>
                                        <input name="cvc" id="cvc" type="text" value="<?php echo $cvc ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;" onkeyup="formatarCvc(this)">
                                    </div>
                                    <br>
                                    <div class="input-group-lg">
                                        <label for="exampleFormControlInput1" class="form-label text-white namezinho">Validade:</label>
                                        <input name="validade" id="validade" type="text" value="<?php echo $validade ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg" style="color: white;" onkeyup="formatarValidade(this)">
                                    </div>
                                    <br>
                                    <button type="button" class="btn btn-outline-secondary btn-lg namezi" data-bs-toggle="modal" data-bs-target="#editarSenha">Alterar senha</button>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php

                }
                ?>
            </div>
        </form>
    </div>

    <!-----------------------------------------------------------------------------------Modal--------------------------------------------------------->

    <div class="modal fade" id="editarSenha" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content bg-dark text-white">
                <div class="modal-header">
                    <h4 class="modal-title " id="exampleModalLabel">Alterar senha</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form name="frmEdtuser" id="frmEdtuser" method="post">
                        <div class="mb-3">
                            <input name="id" id="idusuariosenha" type="hidden" value="<?php echo $_SESSION["idusuario"] ?>" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-lg">
                            <label for="novaSenha" class="form-label">
                                <h5>Nova senha:</h5>
                            </label>
                            <input type="password" class="form-control form-control-sm" name="novaSenha" id="novaSenha" placeholder="Digite a nova senha" aria-label=".form-control-sm">
                        </div>
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <button type="submit" class="btn btn-primary">Salvar alterações</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>


    <script src="./js/conta.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        function formatarCPF(input) {
            var value = input.value.replace(/\D/g, '');

            if (value.length > 11) {
                value = value.slice(0, 11);
            }

            if (value.length <= 11) {
                value = value.replace(/(\d{3})(\d)/, "$1.$2");
                value = value.replace(/(\d{3})(\d)/, "$1.$2");
                value = value.replace(/(\d{3})(\d{1,2})$/, "$1-$2");
            }

            input.value = value;
        }

        function formatarCartao(input) {
            var value = input.value.replace(/\D/g, '');

            if (value.length > 16) {
                value = value.slice(0, 16);
            }

            value = value.replace(/(.{4})/g, '$1 ').trim();

            input.value = value;
        }

        function formatarCvc(input) {
            var value = input.value.replace(/\D/g, '');

            if (value.length > 3) {
                value = value.slice(0, 3);
            }

            input.value = value;
        }

        function formatarValidade(input) {
            var value = input.value.replace(/\D/g, '');

            if (value.length > 4) {
                value = value.slice(0, 4);
            }

            if (value.length > 2) {
                value = value.slice(0, 2) + '/' + value.slice(2);
            }

            input.value = value;
        }
    </script>
</body>

</html>