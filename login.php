<?php
session_start();
if (isset($_SESSION['idusuario'])) {
    header("Location: ini.php");
}
?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="./css/main.css">
</head>

<body>

    <nav>
        <img src="./img/logozipty.png" alt="logo" class="logolog">
    </nav>

    <div class="container-fluid">
        <div class="row">
            <div class="col-4">
                <img src="./img/logologin.png" alt="Zipty" class="imglogin">
            </div>
            <div class="col-8">
                <center>
                    <form method="POST" action="login.php" class="formLogin" id="loginform">
                        <h1 style="color: white;">Login</h1>
                        <p class="subtitle" style="color: white; margin-top: 10px;">Faça seu login logo abaixo:</p>
                        <input type="email" placeholder="Digite seu Email" autofocus="true" name='email' class="inusuario" id="inemail">
                        <br>
                        <input type="password" placeholder="Digite sua Senha" name="senha" class="insenha" id="insenha">
                        <br>
                        <div class="alert alert-danger" role="alert" id="erromsg" style="width:255px; display: none;">
                        </div>
                        <input type="button" value="Logar" class="buttonlogin" name="login" id="button" onclick="fazerlogin()" style="width:255px;">
                        <br><br>
                        <h6 style="color: white;">Não é cadastrado? <span><a href="cadastrar.php" class="aquii">Clique Aqui</a></span></h6>
                    </form>
                </center>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous">
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js" integrity="sha384-BBtl+eGJRgqQAUMxJ7pMwbEyER4l1g+O15P+16Ep7Q9Q+zqX6gSbd85u4mG4QzX+" crossorigin="anonymous">
    </script>
    <script src="js/func.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const aquiiLink = document.querySelector('.aquii');
            aquiiLink.addEventListener('click', function(event) {
                event.preventDefault();
                document.body.classList.add('animar-saida-direita');
                setTimeout(() => {
                    window.location.href = event.target.href;
                }, 500);
            });
        });
    </script>
</body>

</html>