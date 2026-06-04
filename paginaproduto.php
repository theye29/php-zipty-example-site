<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if (isset($_GET['id'])) {
    $idproduto = $_GET['id'];
    $listarproduto = listarId("idprodutos, nome, preco, foto, descricao, peso", "produtos", "idprodutos", $idproduto);
    if ($listarproduto === "Vazio") {
        header("Location: ini.php");
        exit();
    } else {
        $nomeprod = $listarproduto->nome;
        $precoprod = $listarproduto->preco;
        $fotoprod = $listarproduto->foto;
        $descprod = $listarproduto->descricao;
        $pesoprod = $listarproduto->peso;
    }
} else {
    header("Location: ini.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $nomeprod ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="css/styleuser.css">
</head>

<body>
    <header>
        <div class="logo"><a href="ini.php"><img src="./img/logozipty.png" alt="" width="80px" height="80px"></a></div>
        <center>
            <form action="ini.php">
                <button class="vltar">Voltar</button>
            </form>
        </center>



        <nav>
            <ul>
                <li><a href="ini.php">Início</a></li>
                <li><a href="mostrarprodutos.php">Produtos</a></li>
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

    <div class="container">
        <div class="card mt-3" style="max-width: 100%;">
            <div class="row g-0">
                <div class="col-md-4">
                    <img src="img/produtos/<?php echo $fotoprod ?>" class="img-fluid rounded-start" style="width: 300px; height: 300px;" alt="...">
                </div>
                <div class="col-md-8">
                    <div class="card-body">
                        <b>
                            <h3 class="card-title"><?php echo $nomeprod; ?></h3>
                        </b>
                        <h5 class="card-text"><?php echo $descprod; ?></h5>
                        <br>
                        <h5 class="card-text">R$<?php echo $precoprod; ?></h5>
                    </div>
                    <div class="card-footer mt-3" style="background-color: white; border: none;">
                        <form action="carrinho.php" method="POST" name="formulario_comprar_produto">
                            <input type="hidden" value="<?php echo $idproduto ?>" id="idprod" name="idproduto">
                            <button type="submit" class="btn btn-success">Comprar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <section class="products row">
        <?php
        $listartabela = listarTabela('idprodutos, nome, preco, descricao, foto', 'produtos', 'idprodutos');
        if ($listartabela != "Vazio") {
            $contador = 0;
            foreach ($listartabela as $itemprod) {
                if ($contador < 6 and $itemprod->idprodutos != $idproduto) {
                    $contador += 1;
                    $idprod = $itemprod->idprodutos;
                    $fotoprod = $itemprod->foto;
                    $nomeprod = $itemprod->nome;
                    $precoprod = $itemprod->preco;
        ?>
                    <div class="product col-md-2">
                        <img src="./img/produtos/<?php echo $fotoprod; ?>" alt=" " width="110px" height="110px">
                        <br><br>
                        <b><?php echo $nomeprod ?></b>
                        <br><br>
                        <form action="carregarproduto.php" method="POST" name="formulario_abrir_pagina">
                            <input type="hidden" value="<?php echo $idprod ?>" id="idprod" name="idproduto">
                            <button type="submit" class="botnvm">Ver Mais</button>
                        </form>
                    </div>

        <?php
                }
            }
        }
        ?>
    </section>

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
    <script>

    </script>
</body>

</html>