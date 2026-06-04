<?php include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
if (!isset($_SESSION['email'])) {
    header("Location: index.php");
} ?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sobre a Zipty</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="css/sobre.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .background-section {
            background-color: black;
            padding: 60px 15px;
        }

        .text-white {
            color: #fff;
        }

        .img-fluid {
            max-width: 60%;
            height: auto;
        }

        .rounded {
            border-radius: 8px;
        }

        .paragraph-spacing p {
            margin-bottom: 15px;
            line-height: 1.8;
        }

        @media (max-width: 768px) {
            .background-section {
                padding: 40px 15px;
            }

            .col-md-4,
            .col-md-8 {
                text-align: center;
            }

            .img-fluid {
                max-width: 80%;
            }
        }

        .textomisera {
            font-size: 18px;
        }
    </style>

</head>

<body>
    <header>
        <div class="logo"><img src="./img/logozipty.png" alt="" width="80px" height="80px"></div>
        <nav>
            <ul>
                <li><a href="ini.php">Início</a></li>
                <li><a href="mostrarprodutos.php">Produtos</a></li>
                <b>
                    <li><a href="sobre.php" style="font-size: 24px;">Sobre</a></li>
                </b>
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

    <div class="container-fluid background-section text-white">       

        <div class="container-fluid background-section text-white">
            <div class="row align-items-center">
                <div class="col-md-4 text-center mb-4 mb-md-0">
                    <img src="./img/banners-fotos/sobrenos.png" alt="Descrição da Imagem" class="img-fluid rounded">
                </div>
                <div class="col-md-8 paragraph-spacing textomisera">
                    <p>Fundada no ano de 2024, a Zipty é uma empresa especializada em uma ampla gama de produtos no setor de informática e equipamentos eletrônicos.</p>
                    <p>O mercado é altamente competitivo e está em constante expansão. Por isso, qualidade, variedade, garantia e eficiência são essenciais para garantir a total satisfação e confiança dos nossos clientes.</p>
                    <p>Com a crescente demanda por entregas rápidas, identificamos uma oportunidade para criar um serviço que alia velocidade, confiabilidade e um atendimento personalizado.</p>
                    <p>O comprometimento e a dedicação da nossa equipe em oferecer um serviço de excelência têm sido fundamentais para destacar a Zipty no mercado.</p>
                    <p>Nosso foco na experiência do cliente e o treinamento contínuo dos nossos profissionais são chave para superar desafios e oferecer soluções inovadoras.</p>
                    <p>Com uma frota moderna de motocicletas e tecnologia avançada para rastreamento e gerenciamento de rotas, garantimos precisão e agilidade em cada entrega.</p>
                    <p>Hoje, a Zipty é uma referência em entregas rápidas, destacando-se pela eficiência, inovação e compromisso com a satisfação dos nossos clientes.</p>
                </div>
            </div>
        </div>


        <br><br>

    </div>

    <br><br>

    <div class="container-fluid background-grgrgrr">
        <div class="row">
            <div class="col map-container">
                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d943.7713381940675!2d-41.96288663868319!3d-18.883328908825053!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xb1a7d340d00e43%3A0xf3acb8b7a321ccf2!2sSENAI%20Governador%20Valadares%20UI%20Luiz%20Chaves!5e0!3m2!1spt-BR!2sbr!4v1721924210461!5m2!1spt-BR!2sbr" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
            </div>
            <div class="col contact-info">
                <h4 class="fw-bold"><i class="bi bi-shop"></i> MATRIZ-LOJA GOVERNADOR VALADARES/MG:</h4>
                <p>Rua Ivo de Tassis, 120</p>
                <p>Bairro: Nova JK, Gov. Valadares- MG</p>
                <p>CEP: 35045-570</p>
                <br>
                <h4 class="fw-bold">ATENÇÃO: Não recebemos clientes neste Endereço!</h4>
                <br>
                <h4 class="fw-bold"><i class="bi bi-stopwatch"></i> Horários de atendimento:</h4>
                <p>Segunda a Sexta 8h às 12h e das 13h às 18h</p>
                <p>Email: empresazipty@zipty.com</p>
                <p>Telefone: (38) 9 4002-8922</p>
            </div>
        </div>
    </div>

    <br><br>

    <div style="background-image: url(img/banners-fotos/footer.png); padding: 20px; color: white;">
        <div class="footer-content" style="display: flex; justify-content: space-between; max-width: 800px; margin: 0 auto;">
            <div class="contact-info" style="flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Informações de Contato</h3>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Email:</strong> empresazipty@zipty.com</p>
                <p style="font-size: 14px; margin-bottom: 8px;"><strong>Endereço:</strong> SENAI-FIEMG LUIZ CHAVE</p>
                <p style="font-size: 14px;"><strong>Contato:</strong> (38) 9 4002-8922</p>
            </div>
            <div class="copyright" style="text-align: right; flex: 1;">
                <h3 style="font-size: 18px; margin-bottom: 10px;">Direitos Autorais</h3>
                <p style="font-size: 14px; margin-bottom: 8px;">&copy; 2024 Zipty. Todos os direitos reservados.</p>
                <p style="font-size: 12px; opacity: 0.8;">Respeite o trabalho alheio. Plágio é Crime!</p>
                <p style="font-size: 14px; margin-bottom: 8px;">Teve alguma reclamação a fazer ? <a href="denuncias.php">Denunciar!</a></p> 
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script src="scripts.js"></script>
</body>

</html>