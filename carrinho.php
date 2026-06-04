<?php
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';

if (!isset($_SESSION['email'])) {
    header("Location: index.php");
}
$carrinho = listarId("idcarrinho, idusuario", "carrinho", "idusuario", $_SESSION['idusuario']);
if ($carrinho != "Vazio"){
    $idcarrinho = $carrinho -> idcarrinho;
    $_SESSION['idcarrinho'] = $idcarrinho;
} else {
    $_SESSION['idcarrinho'] = 0;
}
if ($_SERVER['REQUEST_METHOD'] == "POST") {
    $quantidade = 0;
    $idusuario = $_SESSION['idusuario'];
    $idcarrinho = listarId("idusuario, idcarrinho", "carrinho", "idusuario", $idusuario);
    if ($idcarrinho == "Vazio") {
        $carrinhoadd = InsertUmId("idusuario", "carrinho", $idusuario);
        $idcarrinho =  listarId("idusuario, idcarrinho", "carrinho", "idusuario", $idusuario);
        $idcarrinho = $idcarrinho->idcarrinho;
    } else {
        $idcarrinho = $idcarrinho->idcarrinho;
    }
    $_SESSION['idcarrinho'] = $idcarrinho;
    $idproduto = $_POST['idproduto'];
    $listarcarrinho = listarPorAlgo("iditenscarrinho, idprodutos, idcarrinho, quantidade", "itenscarrinho", "idprodutos", $idproduto);
    foreach ($listarcarrinho as $item) {
        if ($item->idprodutos == $idproduto && $item->idcarrinho == $_SESSION['idcarrinho']) {
            $quantidade = $item->quantidade;
            $iditenscarrinho = $item->iditenscarrinho;
            $quantidade += 1;
            $addcarrinho = editarTabela("quantidade = $quantidade", "itenscarrinho", 'iditenscarrinho', $iditenscarrinho);
            break;
        }
    }
    if ($quantidade == 0) {
        $addcarrinho = InsertDoisId("idcarrinho, idprodutos", 'itenscarrinho', $idcarrinho, $idproduto);
    }
    header("Location: carrinho.php");
}
?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrinho</title>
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
                                <li><a class="dropdown-item" href="pedidos.php">Pedidos</a></li>
                                <li><a class="dropdown-item" id="di4" href="logout.php">Sair</a></li>

                            </center>
                        </ul>
                    </div>
                </li>
            </ul>
        </nav>
    </header>



    <div class="container">
        <div class="col-10">
            <div class="row">
                <div class="col-1">
                    <img src="img/carrinho.png" alt=" " style="width: 90px; height: 90px; margin: 50%;">
                </div>
            </div>
        </div>

        <?php
        $listacarrinho = listarPorAlgo('iditenscarrinho, idcarrinho, idprodutos, quantidade', 'itenscarrinho', 'idcarrinho', $_SESSION['idcarrinho']);
        if ($listacarrinho == "Vazio") {
        ?>
            <center>
                <h2>Parece que você não tem nenhum produto no carrinho ainda...</h2>
                <h5 class="mb-3">Clique <a href="ini.php" class="aquiaqui"> aqui </a>para começar a comprar!</h5>
            </center>
            <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
            <?php
        } else {
            $pesototal = 0;
            $valortotal = 0;
            foreach ($listacarrinho as $itemcarrinho) {
                $iditenscarrinho = $itemcarrinho->iditenscarrinho;
                $produtoid = $itemcarrinho->idprodutos;
                $qntdproduto = $itemcarrinho->quantidade;
                $produto = listarId('idprodutos, nome, preco, descricao, foto, peso', 'produtos', 'idprodutos', $produtoid);
                $nomeproduto = $produto->nome;
                $descricaoproduto = $produto->descricao;
                $precoproduto = $produto->preco;
                $fotoproduto = $produto->foto;
                $pesoproduto = $produto->peso;
                $pesototal += $pesoproduto * $qntdproduto;
                $valortotal += $precoproduto * $qntdproduto
            ?>

                <br>
                <div class="card" style="max-width: 100%; max-height: 170px;">

                    <div class="row">
                        <button class="button" onclick="deletarAlgo('delprodutocarrinho', <?php echo $iditenscarrinho ?>)">
                            <svg viewBox="0 0 448 512" class="svgIcon">
                                <path d="M135.2 17.7L128 32H32C14.3 32 0 46.3 0 64S14.3 96 32 96H416c17.7 0 32-14.3 32-32s-14.3-32-32-32H320l-7.2-14.3C307.4 6.8 296.3 0 284.2 0H163.8c-12.1 0-23.2 6.8-28.6 17.7zM416 128H32L53.2 467c1.6 25.3 22.6 45 47.9 45H346.9c25.3 0 46.3-19.7 47.9-45L416 128z"></path>
                            </svg>
                        </button>
                        <div class="col-md-2">
                            <img src="img/produtos/<?php echo $fotoproduto ?>" class="img-fluid rounded-start" alt="..." width="120px" style="margin-left: 80px;">
                        </div>
                        <div class="col-md-2 mt-4">
                            <div class="card-body">
                                <?php echo $nomeproduto; ?>
                            </div>
                        </div>
                        <div class="col-md-2 mt-4">
                            <div class="card-body">
                                <button style="border: none; background-color:rgba(0, 0, 0, 0);" onclick="diminuiritem(<?php echo $iditenscarrinho ?>, <?php echo $precoproduto ?>, <?php echo $pesoproduto ?>)"><i class="bi bi-dash-circle"></i></i></button>
                                <span id="<?php echo "item" . $iditenscarrinho ?>"><?php echo $qntdproduto; ?></span>
                                <button style="border: none; background-color:rgba(0, 0, 0, 0);" onclick="adicionaritem(<?php echo $iditenscarrinho ?>, <?php echo $precoproduto ?>, <?php echo $pesoproduto ?>)"><i class="bi bi-plus-circle"></i></button>
                            </div>
                        </div>
                        <div class="col-md-2 mt-4">
                            Peso:
                            <div class="card-body" id="<?php echo "item" . $iditenscarrinho . 'peso' ?>">
                                <?php echo ($pesoproduto * $qntdproduto) / 1000 ?>
                            </div>
                        </div>
                        <div class="col-md-2 mt-4">
                            Valor:
                            <div class="card-body" id="<?php echo "item" . $iditenscarrinho . 'valor' ?>">
                                <?php echo $precoproduto * $qntdproduto ?>
                            </div>
                        </div>
                    </div>
                </div>

            <?php
            }
            ?>
            <br>
            <div class="div" id="erromensagem" style="display : none">

                <div class="error">
                    <div class="error__icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" viewBox="0 0 24 24" height="24" fill="none">
                            <path fill="#393a37" d="m13 13h-2v-6h2zm0 4h-2v-2h2zm-1-15c-1.3132 0-2.61358.25866-3.82683.7612-1.21326.50255-2.31565 1.23915-3.24424 2.16773-1.87536 1.87537-2.92893 4.41891-2.92893 7.07107 0 2.6522 1.05357 5.1957 2.92893 7.0711.92859.9286 2.03098 1.6651 3.24424 2.1677 1.21325.5025 2.51363.7612 3.82683.7612 2.6522 0 5.1957-1.0536 7.0711-2.9289 1.8753-1.8754 2.9289-4.4189 2.9289-7.0711 0-1.3132-.2587-2.61358-.7612-3.82683-.5026-1.21326-1.2391-2.31565-2.1677-3.24424-.9286-.92858-2.031-1.66518-3.2443-2.16773-1.2132-.50254-2.5136-.7612-3.8268-.7612z"></path>
                        </svg>
                    </div>
                    <div class="error__title">Mensagem: Os pedidos escedem o peso máximo de 12kg, por favor, peça 1 motoboy a mais para a entrega ou crie outro pedido!</div>
                    <path fill="#393a37" d="m15.8333 5.34166-1.175-1.175-4.6583 4.65834-4.65833-4.65834-1.175 1.175 4.65833 4.65834-4.65833 4.6583 1.175 1.175 4.65833-4.6583 4.6583 4.6583 1.175-1.175-4.6583-4.6583z"></path>
                    </svg>
                </div>
            </div>
    </div>
    <br>
    <div class="card" style="max-width: 100%; max-height: 170px;">
        <center>
            <div class="row">
                <div class="col-6" style="padding: 15px;">
                    Peso total:
                    <div class="row">
                        <div class="col" style="margin-left: 43%;">
                            <h4 id="pesototal"><?php echo $pesototal / 1000; ?></h4>
                        </div>
                        <div class="col" style="margin-right:40%;">
                            <h4>KG</h4>
                        </div>
                    </div>

                </div>
                <div class="col-6" style="padding: 15px;">
                    Valor total:
                    <div class="row">
                        <div class="col" style="margin-left: 43%;">
                            <h4>R$</h4>
                        </div>
                        <div class="col" style="margin-right:40%;">
                            <h4 id="valortotal"><?php echo $valortotal; ?></h4>
                        </div>
                    </div>

                </div>
            </div>
        </center>
    </div>

    <div class="row">
        <div class="col mt-3">
            <form action="mostrarprodutos.php">
                <button class="btnaddmore" id="botaoadicionarcompra">
                    <p class="textinho mt-3">
                        <b>Adicionar</b>
                    </p>
                </button>
            </form>
        </div>
        <div class="col mt-3 mb-3">
            <button class="btnfincompra" data-bs-toggle="modal" data-bs-target="#modalcompra" id="botaofinalizarcompra">
                <p class="textinho mt-3">
                    <b>Comprar</b>
                </p>
            </button>

        </div>
    </div>
<?php
        }
?>

</div>

</div>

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
            <p style="font-size: 14px; margin-bottom: 8px;">Teve alguma reclamação a fazer ? <a href="denuncias.php" class="btndenunciar">Denunciar!</a></p> 
        </div>
    </div>
</div>

<!--Modal-->

<div class="modal fade" id="modalcompra" tabindex="-1" aria-labelledby="modalcompraLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5" id="modalcompraLabel">Finalizar Pagamento:</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <h4>Escolha um método de pagamento:</h4>
                <center>

                    <select class="funcusermod text-center" id="modmetpag" name="funcaoUsuario" onchange="tipoPagamento()">
                        <option value="S">Escolha uma forma de Pagamento</option>
                        <option value="D">Dinheiro</option>
                        <option value="P">Pix</option>
                        <option value="C">Cartão</option>
                    </select>
                    <div id="endereco-lista">
                        <!-- Lista de endereços será inserida aqui -->
                    </div>

                </center>
                <div id="contentArea">
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
<script src="js/func.js"></script>
<script>
    function tipoPagamento() {
        var tipo = document.getElementById('modmetpag');
        var pagamento = tipo.value;

        var url = '';

        switch (pagamento) {
            case 'D':
                url = 'dinheiroescolha.php';
                break;
            case 'P':
                url = 'pixescolha.php';
                break;
            case 'C':
                url = 'cartaoescolha.php';
                break;
            default:
                url = '';
                break;
        }

        if (url) {
            fetch(url)
                .then(response => response.text())
                .then(data => {
                    document.getElementById('contentArea').innerHTML = data;

                })
                .catch(error => console.error('Error loading content:', error));
        } else {
            document.getElementById('contentArea').innerHTML = '<p> </p>';
        }
    }
    modmetpag.addEventListener('change', function() {

        function comprarcarrinho(form) {
            form.addEventListener('submit', function(event) {
                event.preventDefault();
                var formData = new FormData(form);
                var submitButton = form.querySelector('button[type="submit"]');
                const campoEndereco = form.querySelector('input[name="endereco"]');
                const campoNumero = form.querySelector('input[name="numero"]');
                const campoCep = form.querySelector('input[name="cep"]');
                if (submitButton) {
                    submitButton.disabled = true;
                }
                formData.append("controle", "carrinhocomprar");
                formData.append("tipocompra", modmetpag.value);
                fetch('controle.php', {
                        method: 'POST',
                        body: formData,
                    })
                    .then(response => response.json())
                    .then(data => {
                        console.log(data);
                        if (data.success) {
                            if (data.multiplo) {
                                exibirEnderecos(data.enderecos, campoEndereco, campoNumero, campoCep, form);
                            } else {
                                location.reload();
                                alert(data.message);
                                
                            }

                        } else {
                            alert(data.message);
                        }

                        if (submitButton) {
                            submitButton.disabled = false;
                        }
                    })
                    .catch(error => {
                        console.error('Erro ao buscar itens do carrinho:', error);
                        if (submitButton) {
                            submitButton.disabled = false;
                        }
                    });
            });
        }
        if (modmetpag.value === "C") {
            var checkFormInterval = setInterval(function() {
                var form = document.getElementById('formulario_comprar_carrinho_cartao');
                if (form) {
                    comprarcarrinho(form);
                    clearInterval(checkFormInterval);
                }
            }, 100);
        } else if (modmetpag.value === "D") {
            var checkFormInterval = setInterval(function() {
                var form = document.getElementById('formulario_comprar_carrinho_dinheiro');
                if (form) {
                    comprarcarrinho(form);
                    clearInterval(checkFormInterval);
                }
            }, 100);
        }

    });

    function updateCarrinho() {
        fetch('pegarcarrinho.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
            })
            .then(response => response.json())
            .then(data => {
                console.log(data);
            })
            .catch(error => console.error('Erro ao buscar itens do carrinho:', error));
    }

    function initCartaoEscolha() {
        document.addEventListener('DOMContentLoaded', function() {
            console.log("DOM completamente carregado e analisado");
        });
    }
    document.getElementById('modalcompra').addEventListener('shown.bs.modal', function() {
        updateCarrinho();
        initCartaoEscolha();
    });
    document.getElementById('modalcompra').addEventListener('hidden.bs.modal', function() {
        document.getElementById('contentArea').innerHTML = '<p> </p>';
        document.getElementById('modmetpag').value = 'S';
    });

    function adicionaritem(id, valor, pesoreal) {
        var numero = document.getElementById('item' + String(id));
        var valorElemento = document.getElementById('item' + String(id) + 'valor');
        var pesoElemento = document.getElementById('item' + String(id) + 'peso');
        var pesoTotal = document.getElementById('pesototal');
        var valorTotal = document.getElementById('valortotal');
        var mensagemerro = document.getElementById('erromensagem');
        var botaoadicionarcompra = document.getElementById("botaoadicionarcompra");
        var botafinalizarcompra = document.getElementById("botafinalizarcompra");
        var num = Number(numero.innerText);
        var val = Number(valorElemento.innerText);
        var peso = Number(pesoElemento.innerText) * 1000;
        var pesototal = Number(pesoTotal.innerText) * 1000;
        var valortotal = Number(valorTotal.innerText);

        pesototal -= peso;
        valortotal -= val;
        fetch('mudar.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: "num=" + encodeURIComponent(num + 1) + "&id=" + encodeURIComponent(id),
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    var novoNum = data.numero;
                    var novoValor = novoNum * valor;
                    var novoPeso = (novoNum * pesoreal);
                    numero.innerText = novoNum;
                    valorElemento.innerText = novoValor;
                    pesoElemento.innerText = novoPeso / 1000;

                    pesototal += novoPeso;
                    if (pesototal > 12000) {
                        mensagemerro.style.display = "block";
                        botaoadicionarcompra.style.display = "none";
                        botaofinalizarcompra.style.display = "none";
                    } else {
                        mensagemerro.style.display = "none";

                        botaoadicionarcompra.style.display = "block";
                        botaofinalizarcompra.style.display = "block";
                    }
                    pesoTotal.innerText = Math.max(pesototal / 1000, 0);
                    valortotal += novoValor;
                    valorTotal.innerText = Math.max(valortotal, 0);
                } else {
                    console.error('Erro:', data.message);
                }
            })
            .catch(error => {
                console.error('Erro na requisição:', error);
            });
    }




    function diminuiritem(id, valor, pesoreal) {
        var numero = document.getElementById('item' + String(id));
        var valorElemento = document.getElementById('item' + String(id) + 'valor');
        var pesoElemento = document.getElementById('item' + String(id) + 'peso');
        var pesoTotal = document.getElementById('pesototal');
        var valorTotal = document.getElementById('valortotal');
        var mensagemerro = document.getElementById('erromensagem');
        var num = Number(numero.innerText);
        var val = Number(valorElemento.innerText);
        var peso = Number(pesoElemento.innerText) * 1000;
        var pesototal = Number(pesoTotal.innerText) * 1000;
        var valortotal = Number(valorTotal.innerText);
        pesototal -= peso;
        valortotal -= val;
        fetch('mudar.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: "num=" + encodeURIComponent(num - 1) + "&id=" + encodeURIComponent(id),
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    var novoNum = data.numero;
                    var novoValor = novoNum * valor;
                    var novoPeso = (novoNum * pesoreal);

                    numero.innerText = novoNum;
                    valorElemento.innerText = novoValor;
                    pesoElemento.innerText = novoPeso / 1000;

                    pesototal += novoPeso;
                    if (pesototal > 12000) {
                        mensagemerro.style.display = "block";

                        botaoadicionarcompra.style.display = "none";
                        botaofinalizarcompra.style.display = "none";
                    } else {
                        mensagemerro.style.display = "none";

                        botaoadicionarcompra.style.display = "block";
                        botaofinalizarcompra.style.display = "block";
                    }
                    pesoTotal.innerText = Math.max(pesototal / 1000, 0);
                    valortotal += novoValor;
                    valorTotal.innerText = Math.max(valortotal, 0);
                } else {
                    console.error('Erro:', data.message);
                }
            })
            .catch(error => {
                console.error('Erro na requisição:', error);
            });
    }

    document.addEventListener('DOMContentLoaded', function() {
        var pesoTotalElemento = document.getElementById('pesototal');
        var mensagemerro = document.getElementById('erromensagem');
        var pesoTotal = Number(pesoTotalElemento.innerText) * 1000;

        if (pesoTotal > 12000) {
            mensagemerro.style.display = "block";

            botaoadicionarcompra.style.display = "none";
            botaofinalizarcompra.style.display = "none";
        } else {
            mensagemerro.style.display = "none";

            botaoadicionarcompra.style.display = "block";
            botaofinalizarcompra.style.display = "block";
        }
    });

    function exibirEnderecos(enderecos, endereco, numero, cep, form) {
        const listaDiv = document.getElementById('endereco-lista');
        listaDiv.innerHTML = '';

        if (enderecos.length > 0) {
            const lista = document.createElement('ul');

            enderecos.forEach((item, index) => {
                const listItem = document.createElement('li');
                listItem.textContent = `${item.endereco}`;
                listItem.addEventListener('click', () => {
                    escolherEndereco(item.endereco, endereco, numero, cep, form);
                });
                lista.appendChild(listItem);
            });

            listaDiv.appendChild(lista);
        } else {
            listaDiv.innerHTML = 'Nenhum endereço disponível.';
        }
    }

    function escolherEndereco(index, endereco, numero, cep, form) {
        if (endereco) {
            endereco.value = index;
        }
        if (numero) {
            numero.removeAttribute('required');
            numero.value = "";
        }
        if (cep) {
            cep.value = cep
        }
        form.requestSubmit();
        setTimeout(() => {
            if (numero) {
                numero.setAttribute('required', 'required');
            }
        }, 200);
    }
</script>
</body>

</html>