<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if (!isset($_SESSION['email'])) {
    header("Location: index.php");
}

?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pedidos</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="css/styleuser.css">
</head>

<body>
    <header>
        <div class="logo"><a href="ini.php"><img src="./img/logozipty.png" alt="" width="80px" height="80px"></a></div>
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
        <div class="card mt-4">
            <center>
                <h1>Meus Pedidos:</h1>
            </center>
        </div>
        <br>
        <div class="card" style="margin-top: 14px;">
            <?php
            $listapedidosuser = listarPorAlgo('idpedidos, total, idusuario, idmotoboy, endereco, previsao, formacompra, status', 'pedidos', 'idusuario', $_SESSION['idusuario']);
            if ($listapedidosuser != "Vazio") {
                $funcao = $_SESSION['funcao'];
            ?>
                <table class="table">
                    <thead>
                        <tr>
                            <th scope="col">Número do Pedido:</th>
                            <th scope="col">Previsão de Entrega:</th>
                            <th scope="col">Total:</th>
                            <th scope="col">Status:</th>
                            <th scope="col">Ver Mais:</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        foreach ($listapedidosuser as $itempedidosuser) {
                            $id = $itempedidosuser->idpedidos;
                            $iduser = $itempedidosuser->idusuario;
                            $endereco = $itempedidosuser->endereco;
                            $motoboy = $itempedidosuser->idmotoboy;
                            $previsao = $itempedidosuser->previsao;
                            $formacompra = $itempedidosuser->formacompra;
                            $total = $itempedidosuser->total;
                            $status = $itempedidosuser->status;
                            $nomemotoboy = listarId("idusuario, nome", "usuario", "idusuario", $motoboy);
                            if ($nomemotoboy != "Vazio") {
                                $nomemotoboy = $nomemotoboy->nome;
                            } else {
                                $nomemotoboy = "Aguardando";
                            }
                            if ($status != "F") {
                        ?>
                                <tr>
                                    <th scope="row"><?php echo $id ?></th>
                                    <th scope="row"><?php echo $previsao ?></th>
                                    <th scope="row"><?php echo $total ?></th>
                                    <th scope="row">
                                        <?php
                                        if ($status == "P") {
                                            echo "Pendente";
                                        } else  if ($status == "A") {
                                            echo "Ativo";
                                        } else {
                                            echo "Finalizado";
                                        }
                                        ?>
                                    </th>
                                    <th scope="row">
                                        <button type="button" class="setting-btn" onclick="abrirModalPedido(<?php echo $id ?>, '<?php echo $endereco ?>', '<?php echo $nomemotoboy ?>', '<?php echo $previsao ?>', '<?php echo $formacompra ?>', '<?php echo $total ?>', '<?php echo $status ?>')">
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


    </div>
    </div>
    <br><br><br><br><br><br><br><br><br><br><br>
    <br><br><br><br><br><br><br><br><br>

    <div style="background-image: url(img/banners-fotos/footer.png); padding: 20px; color: white;">
        <div class="footer-content" style="display: flex; justify-content: space-between; max-width: 800px; margin: 0 auto;">
            <div class="contact-info" style="flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Informações de Contato</h3>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Email:</strong> empresazipty@zipty.com</p>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Endereço:</strong> SENAI-FIEMG LUIZ CHAVE</p>
                <p style="font-size: 14px;"><strong>Contato:</strong> (38) 96835-1648</p>
            </div>
            <div class="copyright" style="text-align: right; flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Direitos Autorais</h3>
                <p style="font-size: 14px; margin-bottom: 8px;">&copy; 2024 Zipty. Todos os direitos reservados.</p>
                <p style="font-size: 12px; opacity: 0.8;">Respeite o trabalho alheio. Plágio é Crime!</p>
                <p style="font-size: 14px; margin-bottom: 8px;">Teve alguma reclamação a fazer ? <a href="denuncias.php">Denunciar!</a></p> 
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalSettingsPedidos" tabindex="-1" aria-labelledby="modalSettingsPedidos" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5" id="modalTituloPedidos">Informações do Pedido</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">


                    <ul style="text-decoration: none;">
                        <li style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            <center>
                                <div class="dropdown">
                                    <button class="btn btn-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" onclick="listarProdutos(document.getElementById('idpedidoedit').value)">
                                        Produtos:
                                    </button>
                                    <ul id="dropdown-menu" class="dropdown-menu" style="background-color: white; margin: 5px;">

                                    </ul>
                                </div>
                            </center>
                        </li>
                        <li id="idenderecoedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Endereço do Comprador
                        </li>
                        <li id="idmotoboyedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Motoboy que entregará
                        </li>
                        <li id="idprevisaoedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Previsão para a Chegada do Produto
                        </li>
                        <li id="idformacompraedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Forma da Compra
                        </li>
                        <li id="idprecoedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Total
                        </li>
                        <li id="idstatusedit" style="list-style: none; background-color: rgba(0,0,0,0.1); margin-right: 7%; padding: 7px;">
                            Status
                        </li>
                    </ul>


                </div>
                <div class="modal-footer">
                    <form action="">
                        <input type="hidden" id="idpedidoedit" name="idproduto">
                        <button class="btndeleter" onclick="deletarAlgo('deletarpedido', document.getElementById('idpedidoedit').value, '')">
                            <svg viewBox="0 0 448 512" class="svgIcon">
                                <path d="M135.2 17.7L128 32H32C14.3 32 0 46.3 0 64S14.3 96 32 96H416c17.7 0 32-14.3 32-32s-14.3-32-32-32H320l-7.2-14.3C307.4 6.8 296.3 0 284.2 0H163.8c-12.1 0-23.2 6.8-28.6 17.7zM416 128H32L53.2 467c1.6 25.3 22.6 45 47.9 45H346.9c25.3 0 46.3-19.7 47.9-45L416 128z"></path>
                            </svg>
                        </button>
                    </form>

                </div>
            </div>
        </div>
    </div>
    <script>
        function listarProdutos(id) {
            fetch('produtospedido.php', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'id=' + encodeURIComponent(id),
                })
                .then(response => response.json())
                .then(data => {
                    console.log(data);
                    if (data.success) {
                        const dropdownMenu = document.getElementById('dropdown-menu');
                        dropdownMenu.innerHTML = '';
                        data.lista.forEach(item => {
                            const li = document.createElement('li');
                            const hr = document.createElement('hr');
                            li.textContent = `${item.nome}`;
                            dropdownMenu.appendChild(hr);
                            dropdownMenu.appendChild(li);

                        });
                    } else {
                        alert(data.message);
                    }

                })
                .catch(error => {
                    console.error('Erro na requisição', error)
                });
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
    <script src="js/func.js"></script>


</body>

</html>