<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

?>

<!doctype html>
<html lang="pt-br">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Produtos da Zipty</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="css/styleemp.css">
</head>

<body>

    <header>
        <div class="logo"><img src="./img/logozipty.png" alt="" width="80px" height="80px"></div>
        <nav>
            <ul>
                <li><a href="ini.php">Início</a></li>
                <b>
                    <li><a href="mostrarprodutos.php" style="font-size: 21px;">Produtos</a></li>
                </b>
                <li><a href="sobre.php">Sobre</a></li>
                <li>
                    <div class="dropdown">
                        <a class="" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <img src="img/<?php echo $_SESSION['foto'] ?>" alt=" " class="fotouser">
                        </a>
                        <ul class="dropdown-menu mt-4">
                            <center>
                                <?php
                                if ($_SESSION['funcao'] == "A") {
                                ?>
                                    <li><a class="dropdown-item" id="di3" href="dashboard.php">Dashboard-Adm</a></li>
                                <?php
                                } else if ($_SESSION['funcao'] == "M") {
                                ?>
                                    <li><a class="dropdown-item" id="di3" href="dashboard.php">Pedidos</a></li>
                                <?php
                                }
                                ?>
                                <li><a class="dropdown-item" id="di1" href="conta.php">Minha Conta</a></li>
                                <li><a class="dropdown-item" href="carrinho.php">Carrinho</a></li>
                                <li><a class="dropdown-item" href="pedidos.php">Meus Pedidos</a></li>
                                <li><a class="dropdown-item" id="di4" href="logout.php">Sair</a></li>
                            </center>
                        </ul>
                    </div>
                </li>
            </ul>
        </nav>
    </header>

    <div class="container mt-4">

        <div class="col-11" style="margin-top: 40px;">
            <form class="d-flex mt-3" role="search" style="width: 109.5%;">
                <input class="form-control me-2" type="search" placeholder="Buscar" aria-label="Search" onkeyup="barraDePesquisaVendas()" id="idprodutopesquisar">
                <button class="btn btn-success" type="submit"><i class="bi bi-search"></i></button>
            </form>
        </div>

        <center>
            <h5 class="mt-3" style="background-color: black; color:white; padding-top: 8px; padding-bottom: 10px;">
                Produtos
            </h5>
        </center>
        <div class="row" id="meumenu">
            <?php
            $listartabela = listarTabela('idprodutos, foto, nome, preco, descricao', 'produtos', 'idprodutos');
            if ($listartabela != "Vazio") {
                $contador = 0;
                foreach ($listartabela as $itemproduto) {

                    $idproduto = $itemproduto->idprodutos;
                    $fotoproduto = $itemproduto->foto;
                    $nomeproduto = $itemproduto->nome;
                    $precoproduto = $itemproduto->preco;
                    $descricaoproduto = $itemproduto->descricao;
            ?>

                    <div class="col-md-3 produto-item">
                        <div class="card mb-3" style="width: 310px; height: 220px">
                            <div class="row g-0">
                                <div class="col-md-5 mt-3">
                                    <img src="img/produtos/<?php echo $fotoproduto; ?>" class="" width="100px" height="100px" alt="..." style="margin-left: 10px; border-radius: 5px;">
                                </div>
                                <div class="col-md-7">
                                    <center>
                                        <div class="card-body">
                                            <b>
                                                <p class="titulo-card" style="font-size: 16px;">
                                                    <span><?php echo $nomeproduto; ?></span>
                                                </p>
                                            </b>
                                            <h5 class="subtitulo-card">Preço: <?php echo $precoproduto; ?></h5>
                                        </div>
                                        <div class="card-footer mt-2" style="background-color:rgba(0, 0, 0, 0); border:none;">
                                            <form action="carregarproduto.php" method="POST" name="formulario_abrir_pagina">
                                                <input type="hidden" value="<?php echo $idproduto ?>" id="idprod" name="idproduto">
                                                <button class="btn-vermais">Ver Mais</button>
                                            </form>
                                        </div>
                                    </center>
                                </div>
                            </div>
                        </div>
                    </div>

                <?php

                }
            } else {
                ?>
                <div>
                    <h1 class="text-center">Não há produtos cadastrados</h1>
                </div>

            <?php
            }
            ?>
        </div>
        <div id="mensagemNaoEncontrado" style="display: none; margin-bottom: 20px;" class="text-center">
            <h1>Nenhum Produto foi Encontrado...</h1>
            <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
            <br><br><br>
        </div>
    </div>

    <div style="background-image: url(img/banners-fotos/footer.png); padding: 20px; color: white;">
        <div class="footer-content" style="display: flex; justify-content: space-between; max-width: 800px; margin: 0 auto;">
            <div class="contact-info" style="flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Informações de Contato</h3>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Email:</strong> empresazipty@zipty.com</p>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Endereço:</strong> SENAI-FIEMG LUIZ CHAVE</p>
                <p style="font-size: 14px;"><strong>Contato:</strong> (38) 94002-8922</p>
            </div>
            <div class="copyright" style="text-align: right; flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Direitos Autorais</h3>
                <p style="font-size: 14px; margin-bottom: 8px;">&copy; 2024 Zipty. Todos os direitos reservados.</p>
                <p style="font-size: 12px; opacity: 0.8;">Respeite o trabalho alheio. Plágio é Crime!</p>
                <p style="font-size: 14px; margin-bottom: 8px;">Teve alguma reclamação a fazer ? <a href="denuncias.php">Denunciar!</a></p> 
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
    <script src="js/func.js"></script>
</body>

</html>