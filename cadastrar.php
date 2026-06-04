<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="./css/cadastro.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
</head>

<body>

    <nav>
        <img src="./img/3.png" alt="logo" class="logolog">
    </nav>

    <div class="container-fluid">
        <div class="row">
            <div class="col-7">
                <center>
                    <div id="choiceContainer" class="choiceContainer" style="margin-top: 20%;">
                        <div class="botao-escolha" style="margin-right: 7%;" onclick="carregarCoisa('cadastrocliente')">
                            <div class="emoji"><img src="./img/10.png" alt="" style="width: 100px; height: 100px;"></div>
                        </div>
                        <div class="botao-escolha" onclick="carregarCoisa('cadastromotoboy')">
                            <div class="emoji"><img src="./img/11.png" alt="" style="width: 100px; height: 100px;"></div>
                        </div>
                    </div>
                    <div id="mudar">

                    </div>

                </center>
            </div>
            <div class="col-5">
                <img src="./img/6.png" alt="logo" class="imgcad">
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js" integrity="sha384-BBtl+eGJRgqQAUMxJ7pMwbEyER4l1g+O15P+16Ep7Q9Q+zqX6gSbd85u4mG4QzX+" crossorigin="anonymous"></script>
    <script src="js/func.js"></script>
    <script>
        function carregarCoisa(controle) {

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
                        document.getElementById('mudar').innerHTML = data;
                        const choiceContainer = document.getElementById('choiceContainer');
                        choiceContainer.style.opacity = '0';

                        setTimeout(() => {
                            choiceContainer.style.display = 'none';
                            const formContainer = document.getElementById('formContainer');
                            formContainer.style.display = 'block';
                            formContainer.style.opacity = '1';
                        }, 500);
                    })
                    .catch(error => console.error('Erro na requisição:', error));
            }
        }

        function voltarEscolha() {
            const formContainer = document.getElementById('formContainer');
            formContainer.style.opacity = '0';

            setTimeout(() => {
                formContainer.style.display = 'none';
                const choiceContainer = document.getElementById('choiceContainer');
                choiceContainer.style.display = 'flex';
                choiceContainer.style.opacity = '1';
            }, 500);
        }

        document.addEventListener('DOMContentLoaded', function() {
            const aquiiLink = document.querySelector('.aquii');
            aquiiLink.addEventListener('click', function(event) {
                event.preventDefault();
                document.body.classList.add('animar-entrada-esquerda');
                setTimeout(() => {
                    window.location.href = event.target.href;
                }, 500);
            });
        });
    </script>
</body>

</html>