<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if (!isset($_SESSION['email']) or ($_SESSION['funcao'] != "A" and $_SESSION['funcao'] != "M")) {
    header("Location: ini.php");
}
?>

<!doctype html>
<html lang="pt-br">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard de <?php echo $_SESSION['nome']; ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="css/styledash.css">
</head>

<body>

    <header>
        <div class="logo"><a href="dashboard.php"><img src="./img/logozipty.png" alt="" width="80px" height="80px"></a></div>
        <nav>
            <ul>
                <li>
                    <div class="dropdown">
                        <a class="" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <img src="img/<?php echo $_SESSION['foto'] ?>" alt=" " class="fotouser">
                        </a>
                        <ul class="dropdown-menu mt-4">
                            <center>
                                <li><a class="dropdown-item" id="di1" href="conta.php">Minha Conta</a></li>
                                <li><a class="dropdown-item" id="di2" href="carrinho.php">Carrinho</a></li>
                                <li><a class="dropdown-item" id="di2" href="pedidos.php">Meus Pedidos</a></li>
                                <li><a class="dropdown-item" id="di3" href="ini.php">Voltar</a></li>
                                <li><a class="dropdown-item" id="di4" href="logout.php">Sair</a></li>
                            </center>
                        </ul>
                    </div>
                </li>
            </ul>
        </nav>
    </header>

    <div class="row">
        <div class="col-2" id="dashdash" style="background-color: rgb(143, 143, 143);">
            <center>

                <head>
                    <p class="titledash">SEJA BEM VINDO</p>
                    <p class="subtitledash"><?php echo $_SESSION['nome'] ?></p>
                </head>
            </center>
            <?php
            if ($_SESSION['funcao'] == "A") {
            ?>
                <div class="input">
                    <button class="value" onclick="carregarConteudo('listarusuarios')">
                        Usuários
                    </button>
                    <button class="value" onclick="carregarConteudo('listarmotoboys')">
                        Motoboys
                    </button>
                    <button class="value" onclick="carregarConteudo('listarpedidos')">
                        Pedidos
                    </button>
                    <button class="value" onclick="carregarConteudo('listarprodutos')">
                        Produtos
                    </button>
                    <button class="value" onclick="carregarConteudo('listardenuncias')">
                        Denuncias
                    </button>
                </div>

            <?php
            } else {
            ?>

                <!-- AREA MOTOBOY -->

                <ul class="ululul">
                    <br>
                    <?php
                    $listarativo = listarId('idusuario, ativo', 'usuario', 'idusuario', $_SESSION['idusuario']);
                    if (!isset($listarativo->ativo) or $listarativo->ativo == "D") {
                    ?>

                        <div class="input">
                            <button class="value" onclick="alertar('Você não está Trabalhando no Momento!')">
                                Pedidos
                            </button>
                            <button class="value" onclick="alertar('Você não está Trabalhando no Momento!')">
                                Em Andamento
                            </button>
                            <button class="value" onclick="alertar('Você não está Trabalhando no Memento!')">
                                Finalizados
                            </button>
                        </div>

                    <?php
                    } else {
                    ?>

                        <div class="input">
                            <button class="value" onclick="carregarConteudo('listarpedidos')">
                                Pedidos
                            </button>
                            <button class="value" onclick="carregarConteudo('listarPedidosMoto')">
                                Em Andamento
                            </button>
                            <button class="value" onclick="carregarConteudo('listarFinalizados')">
                                Finalizados
                            </button>
                        </div>

                    <?php
                    }
                    ?>

                    <br>
                    <?php

                    if ($listarativo != "Vazio") {
                        if (!isset($listarativo->ativo) or $listarativo->ativo == "D") {
                    ?>
                            <center>
                                <li style="list-style: none;"><button onclick="mudarEstado(<?php echo $_SESSION['idusuario'] ?>)" class="lilili-start" style="padding-right: 35%; padding-left: 30%;">Começar</button></li>
                            </center>
                        <?php
                        } else {
                        ?>
                            <li style="list-style: none;"><button onclick="mudarEstado(<?php echo $_SESSION['idusuario'] ?>)" class="lilili-finish" style="padding-right: 35%; padding-left: 30%;">Terminar</button></li>
                        <?php
                        }
                    } else {
                        ?>
                        Motoboy Nao encontrado
                    <?php
                    }
                    ?>

                </ul>

            <?php
            }
            ?>
        </div>
        <div class="col-10" id="conteudo">
            <?php



            ?>
        </div>
    </div>

    <div class="modal fade" id="modalverproduto" tabindex="-1" aria-labelledby="modalverprodutoLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="#" method="POST" name="formularioEditarprodutos" id="formularioEditarprodutos" enctype="multipart/form-data">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="modalverprodutoLabel">Ver Mais Sobre</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <ul class="itens-brabos">
                            <input type="hidden" id="modalProdutoId" name="idProduto">
                            <p>Nome:</p>
                            <input class="infos" id="modalProdutoNome" name="nome" type="text">
                            <br>
                            <hr>
                            <p>Preço:</p>
                            <input class="infos" id="modalProdutoPreco" name="preco" type="text">
                            <br>
                            <hr>
                            <p>Descrição:</p>
                            <input class="infos" id="modalProdutoDescricao" name="desc" type="text">
                            <br>
                            <hr>
                            <p>Peso:</p>
                            <input class="infos" id="modalProdutoPeso" name="peso" type="text">
                            <br>
                            <hr>
                            <p>Coloque a Imagem Abaixo:</p>
                            <img id="imgPhoto" src="img/produtos/<?php echo $foto ?>" class="card-img" alt="Selecione uma imagem" style="width: 100px; height: 100px; border-radius: 10px;">
                            <br>
                            <a class="btaltfoto" id="altfotoprod" type="button">Alterar foto</a>
                            <input hidden type="file" class="filf" id="flImage" accept="img/produtos/*" value="<?php echo $foto ?>">
                        </ul>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="butao" onclick="deletarAlgo('delproduto', document.getElementById('modalProdutoId').value, 'listarprodutos')">
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 69 14" class="svgIcon bin-top">
                                <g clip-path="url(#clip0_35_24)">
                                    <path fill="black" d="M20.8232 2.62734L19.9948 4.21304C19.8224 4.54309 19.4808 4.75 19.1085 4.75H4.92857C2.20246 4.75 0 6.87266 0 9.5C0 12.1273 2.20246 14.25 4.92857 14.25H64.0714C66.7975 14.25 69 12.1273 69 9.5C69 6.87266 66.7975 4.75 64.0714 4.75H49.8915C49.5192 4.75 49.1776 4.54309 49.0052 4.21305L48.1768 2.62734C47.3451 1.00938 45.6355 0 43.7719 0H25.2281C23.3645 0 21.6549 1.00938 20.8232 2.62734ZM64.0023 20.0648C64.0397 19.4882 63.5822 19 63.0044 19H5.99556C5.4178 19 4.96025 19.4882 4.99766 20.0648L8.19375 69.3203C8.44018 73.0758 11.6746 76 15.5712 76H53.4288C57.3254 76 60.5598 73.0758 60.8062 69.3203L64.0023 20.0648Z"></path>
                                </g>
                                <defs>
                                    <clipPath id="clip0_35_24">
                                        <rect fill="white" height="14" width="69"></rect>
                                    </clipPath>
                                </defs>
                            </svg>
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 69 57" class="svgIcon bin-bottom">
                                <g clip-path="url(#clip0_35_22)">
                                    <path fill="black" d="M20.8232 -16.3727L19.9948 -14.787C19.8224 -14.4569 19.4808 -14.25 19.1085 -14.25H4.92857C2.20246 -14.25 0 -12.1273 0 -9.5C0 -6.8727 2.20246 -4.75 4.92857 -4.75H64.0714C66.7975 -4.75 69 -6.8727 69 -9.5C69 -12.1273 66.7975 -14.25 64.0714 -14.25H49.8915C49.5192 -14.25 49.1776 -14.4569 49.0052 -14.787L48.1768 -16.3727C47.3451 -17.9906 45.6355 -19 43.7719 -19H25.2281C23.3645 -19 21.6549 -17.9906 20.8232 -16.3727ZM64.0023 1.0648C64.0397 0.4882 63.5822 0 63.0044 0H5.99556C5.4178 0 4.96025 0.4882 4.99766 1.0648L8.19375 50.3203C8.44018 54.0758 11.6746 57 15.5712 57H53.4288C57.3254 57 60.5598 54.0758 60.8062 50.3203L64.0023 1.0648Z"></path>
                                </g>
                                <defs>
                                    <clipPath id="clip0_35_22">
                                        <rect fill="white" height="57" width="69"></rect>
                                    </clipPath>
                                </defs>
                            </svg>
                        </button>

                        <button type="submit" class="editBtn" name="produtoEditBotao" id="produtoEditBotao" onclick=" editarFormulario('formularioEditarprodutos', 'editproduto', 'listarprodutos', true, 'flImage');">
                            <svg height="1em" viewBox="0 0 512 512">
                                <path d="M410.3 231l11.3-11.3-33.9-33.9-62.1-62.1L291.7 89.8l-11.3 11.3-22.6 22.6L58.6 322.9c-10.4 10.4-18 23.3-22.2 37.4L1 480.7c-2.5 8.4-.2 17.5 6.1 23.7s15.3 8.5 23.7 6.1l120.3-35.4c14.1-4.2 27-11.8 37.4-22.2L387.7 253.7 410.3 231zM160 399.4l-9.1 22.7c-4 3.1-8.5 5.4-13.3 6.9L59.4 452l23-78.1c1.4-4.9 3.8-9.4 6.9-13.3l22.7-9.1v32c0 8.8 7.2 16 16 16h32zM362.7 18.7L348.3 33.2 325.7 55.8 314.3 67.1l33.9 33.9 62.1 62.1 33.9 33.9 11.3-11.3 22.6-22.6 14.5-14.5c25-25 25-65.5 0-90.5L453.3 18.7c-25-25-65.5-25-90.5 0zm-47.4 168l-144 144c-6.2 6.2-16.4 6.2-22.6 0s-6.2-16.4 0-22.6l144-144c6.2-6.2 16.4-6.2 22.6 0s6.2 16.4 0 22.6z"></path>
                            </svg>
                        </button>

                    </div>
                </form>

            </div>
        </div>
    </div>

    <div class="modal fade" id="modalVerMais" tabindex="-1" aria-labelledby="modalVerMais" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="#" name="formulario_aceitar_pedido" id="formulario_aceitar_pedido" method="POST">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Pedido <span id="tituloidpedido"></span></h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <style>
                            .input-container {
                                position: relative;
                                margin: 50px auto;
                                width: 90%;
                            }

                            .input-container input[type="text"] {
                                font-size: 18px;
                                width: 100%;
                                border: none;
                                border-bottom: 2px solid #ccc;
                                padding: 5px 0;
                                background-color: transparent;
                                outline: none;
                            }

                            .input-container .label {
                                position: absolute;
                                top: 0;
                                left: 0;
                                color: #ccc;
                                transition: all 0.3s ease;
                                pointer-events: none;
                            }

                            .input-container input[type="text"]:focus~.label,
                            .input-container input[type="text"]:valid~.label {
                                top: -20px;
                                font-size: 16px;
                                color: #333;
                            }

                            .input-container .underline {
                                position: absolute;
                                bottom: 0;
                                left: 0;
                                height: 2px;
                                width: 100%;
                                background-color: #333;
                                transform: scaleX(0);
                                transition: all 0.3s ease;
                            }

                            .input-container input[type="text"]:focus~.underline,
                            .input-container input[type="text"]:valid~.underline {
                                transform: scaleX(1);
                            }
                        </style>
                        <div class="input-container">
                            <label for="">Número:</label>
                            <input required="" class="inputzinho" type="text" id="idnumeropedido" disabled>
                            <div class="underline"></div>
                        </div>
                        <div class="input-container">
                            <label for="">Endereço:</label>
                            <input required="" class="inputzinho" type="text" id="idenderecopedido" disabled>
                            <div class="underline"></div>
                        </div>
                        <div class="input-container">
                            <label for="">Tempo de Entrega:</label>
                            <input required="" class="inputzinho" type="text" id="idtempoentregapedido" disabled>
                            <div class="underline"></div>
                        </div>
                        <div class="input-container">
                            <label for="">Peso:</label>
                            <input required="" class="inputzinho" type="text" id="idpesopedido" disabled>
                            <div class="underline"></div>
                        </div>
                        <?php
                        if ($_SESSION['funcao'] == "A") {
                        ?>
                            <div class="input-container">
                                <label for="">Motoboy:</label>
                                <input required="" class="inputzinho" type="text" id="idmotoboypedido" disabled>
                                <div class="underline"></div>
                            </div>
                            <div class="input-container">
                                <label for="">Comprador:</label>
                                <input required="" class="inputzinho" type="text" id="idusuariopedido" disabled>
                                <div class="underline"></div>
                            </div>
                        <?php
                        }

                        ?>

                        <input type="hidden" id="pedidoescondido" name="idpedido">
                    </div>
                    <?php
                    if ($_SESSION['funcao'] == "M") {
                    ?>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Voltar</button>


                            <button type="submit" class="btn btn-success">Aceitar Entrega</button>

                        </div>
                    <?php
                    }
                    ?>
                </form>
            </div>

        </div>
    </div>

    <div class="modal fade" id="modaladdproduto" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="#" method="POST" name="formulario_adicionar_produto" id="formulario_adicionar_produto" enctype="multipart/form-data">
                    <div class="modal-header">
                        <center>
                            <h5>Cadastrar Produto</h5>
                        </center>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="input-container">
                            <input placeholder="Nome" class="input-field" type="text" id="modalAddNome" name="nome">
                            <label for="input-field" class="input-label" for="modalAddNome">Nome</label>
                            <span class="input-highlight"></span>
                        </div>
                        <br>
                        <div class="input-container">
                            <input placeholder="Preço" class="input-field" type="text" id="modalAddPreco" name="preco">
                            <label for="input-field" class="input-label" for="modalAddPreco">Preço</label>
                            <span class="input-highlight"></span>
                        </div>
                        <br>
                        <div class="input-container">
                            <input placeholder="Descrição" class="input-field" type="text" id="modalAddDesc" name="desc">
                            <label for="input-field" class="input-label" for="modalAddDesc">Descrição</label>
                            <span class="input-highlight"></span>
                        </div>
                        <br>
                        <label for="modalAddFoto" class="custum-file-upload">
                            <div class="icon">
                                <svg viewBox="0 0 24 24" fill="" xmlns="http://www.w3.org/2000/svg">
                                    <g id="SVGRepo_bgCarrier" stroke-width="0"></g>
                                    <g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g>
                                    <g id="SVGRepo_iconCarrier">
                                        <path fill-rule="evenodd" clip-rule="evenodd" d="M10 1C9.73478 1 9.48043 1.10536 9.29289 1.29289L3.29289 7.29289C3.10536 7.48043 3 7.73478 3 8V20C3 21.6569 4.34315 23 6 23H7C7.55228 23 8 22.5523 8 22C8 21.4477 7.55228 21 7 21H6C5.44772 21 5 20.5523 5 20V9H10C10.5523 9 11 8.55228 11 8V3H18C18.5523 3 19 3.44772 19 4V9C19 9.55228 19.4477 10 20 10C20.5523 10 21 9.55228 21 9V4C21 2.34315 19.6569 1 18 1H10ZM9 7H6.41421L9 4.41421V7ZM14 15.5C14 14.1193 15.1193 13 16.5 13C17.8807 13 19 14.1193 19 15.5V16V17H20C21.1046 17 22 17.8954 22 19C22 20.1046 21.1046 21 20 21H13C11.8954 21 11 20.1046 11 19C11 17.8954 11.8954 17 13 17H14V16V15.5ZM16.5 11C14.142 11 12.2076 12.8136 12.0156 15.122C10.2825 15.5606 9 17.1305 9 19C9 21.2091 10.7909 23 13 23H20C22.2091 23 24 21.2091 24 19C24 17.1305 22.7175 15.5606 20.9844 15.122C20.7924 12.8136 18.858 11 16.5 11Z" fill=""></path>
                                    </g>
                                </svg>
                            </div>
                            <div class="text">
                                <span>Cadastre a foto do produto aqui</span>
                            </div>
                            <input id="modalAddFoto" name="foto" type="file">
                        </label>
                        <br>
                        <div class="input-container">
                            <input placeholder="Peso" class="input-field" type="text" id="modalAddPeso" name="peso">
                            <label for="input-field" class="input-label" for="modalAddPeso">Peso</label>
                            <span class="input-highlight"></span>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="butaosinho" data-bs-dismiss="modal">
                            <span class="butaosinho__text">Voltar</span>
                            <span class="butaosinho__icon"><svg xmlns="http://www.w3.org/2000/svg" width="24" viewBox="0 0 24 24" stroke-width="2" stroke-linejoin="round" stroke-linecap="round" stroke="currentColor" height="24" fill="none" class="svg">
                                    <line y2="12" y1="12" x2="19" x1="5"></line>
                                </svg></span>
                        </button>

                        <button type="submit" class="butaosinho" name="btnadicionarproduto" id="btnadicionarproduto">
                            <span class="butaosinho__text">Adicionar</span>
                            <span class="butaosinho__icon"><svg xmlns="http://www.w3.org/2000/svg" width="24" viewBox="0 0 24 24" stroke-width="2" stroke-linejoin="round" stroke-linecap="round" stroke="currentColor" height="24" fill="none" class="svg">
                                    <line y2="19" y1="5" x2="12" x1="12"></line>
                                    <line y2="12" y1="12" x2="19" x1="5"></line>
                                </svg></span>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modalMapa" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5" id="exampleModalLabel">Localização em Tempo Real:</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div id="container-mapa"></div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalaceitarcodigo" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="" id="formulario_confirmar_codigo" method="POST">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Modal title</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="input-container">
                            <input type="hidden" id="idpedidoconfirmar" name="idpedido">
                            <input type="text" id="idcodigopedido" required="required" name="codigo">
                            <label for="idcodigopedido" class="label">Insira o Código:</label>
                            <div class="underline"></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Voltar</button>
                        <button type="submit" class="btn btn-success" id="btnconfirmarpedido">Confirmar</button>
                    </div>
                </form>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
    <script>
        let intervalId = null;

        function carregarConteudo(controle) {

            if (controle) {
                fetch('controle.php', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: 'controle=' + encodeURIComponent(controle),
                    })
                    .then(response => response.text())
                    .then(data => {
                        document.getElementById('conteudo').innerHTML = data;
                    })
                    .catch(error => console.error('Erro na requisição:', error));
            }
        }

        function mudarEstado(idcontrole) {

            if (idcontrole) {
                fetch('mudarestado.php', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: 'idcontrole=' + encodeURIComponent(idcontrole),
                    })
                    .then(response => response.json())
                    .then(data => {
                        console.log(data);
                        alert(data.message)
                        if (data.success) {
                            location.reload();
                        }
                    })
                    .catch(error => console.error('Erro na requisição:', error));
            }
        }

        function alertar(mensagem) {
            alert(mensagem)
        }

        function abrirModalUsuario(id, nome, cpf, email, funcao) {
            var idUsuario = document.getElementById("modalUsuarioId");
            var idNome = document.getElementById("modalUsuarioNome");
            var idCpf = document.getElementById("modalUsuarioCpf");
            var idEmail = document.getElementById("modalUsuarioEmail");
            var idFuncao = document.getElementById("modalUsuarioFuncao");

            if (idUsuario) {
                idUsuario.focus();
            }
            idUsuario.value = id;
            idNome.innerHTML = nome;
            idCpf.innerHTML = cpf;
            idEmail.innerHTML = email;
            idFuncao.value = funcao;

            abrirFecharModal('modalverusuario', "A")
        }

        function abrirModalProdutos(id, nome, preco, descricao, foto, peso) {
            var idProdutos = document.getElementById("modalProdutoId");
            var idNome = document.getElementById("modalProdutoNome");
            var idPreco = document.getElementById("modalProdutoPreco");
            var idDescricao = document.getElementById("modalProdutoDescricao");
            var idPeso = document.getElementById("modalProdutoPeso");
            var idFoto = document.getElementById("imgPhoto");
            if (idProdutos) {
                idProdutos.focus();
            }
            idProdutos.value = id;
            idNome.value = nome;
            idPreco.value = preco;
            idDescricao.value = descricao;
            idPeso.value = peso;
            idFoto.src = "img/produtos/" + foto;
            abrirFecharModal('modalverproduto', "A");
        }


        function abrirFecharModal(nomeModal, abrirOuFechar) {

            var modal = new bootstrap.Modal(document.getElementById(nomeModal));

            if (abrirOuFechar === 'A') {
                modal.show();

            } else {
                modal.hide();
            }
        }

        function editarFormulario(formularioEditar, elementoEdit, listarElemento, foto, fotoinput) {
            document.getElementById(formularioEditar).addEventListener('submit', function(event) {
                event.preventDefault();
                var formData = new FormData(this);
                formData.append('controle', elementoEdit);
                if (foto) {
                    var fileinput = document.getElementById(fotoinput);
                    formData.append('foto', fileinput.files[0]);
                }

                fetch('controle.php', {
                        method: 'POST',
                        body: formData,
                    })
                    .then(response => response.json())
                    .then(data => {
                        console.log(data);
                        if (data.success) {
                            alert(data.message);
                            location.reload();
                            carregarConteudo(listarElemento);
                        } else {
                            alert(data.message);
                        }
                    })
                    .catch(error => {
                        console.error('Erro na requisição:', error);
                    });
            });
        }

        function deletarAlgo(controle, id, controle2) {
            fetch('controle.php', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'controle=' + encodeURIComponent(controle) + '&id=' + encodeURIComponent(id),
                })
                .then(response => response.json())
                .then(data => {
                    console.log(data)
                    if (data.success = "true") {
                        alert(data.message);
                        carregarConteudo(controle2);
                        location.reload();
                    } else {
                        alert(data.message);
                    }
                })
                .catch(error => {
                    console.error('Erro na requisição:', error);
                });
        };

        document.addEventListener('DOMContentLoaded', (event) => {
            let phota = document.getElementById('altfotoprod');
            let photo = document.getElementById('imgPhoto');
            let file = document.getElementById('flImage');

            phota.addEventListener('click', () => {
                file.click();
            });

            photo.addEventListener('click', () => {
                file.click();
            });

            file.addEventListener('change', (event) => {
                // Verifica se há um arquivo selecionado
                if (file.files && file.files[0]) {
                    let reader = new FileReader();

                    reader.onload = () => {
                        photo.src = reader.result;
                    }

                    reader.readAsDataURL(file.files[0]);
                }
            });
        });
    </script>
    <script src="js/func.js"></script>
</body>

</html>