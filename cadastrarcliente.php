<form method="POST" action="login.php" class="formCadastro" id="formContainer" enctype="multipart/form-data">
    <h1>Cadastre-se Já</h1>
    <p class="subtitle">Digite os seus dados de acesso no campo abaixo.</p>
    <input type="text" placeholder="Digite seu nome" autofocus="true" name='usuario' id="inusuariocad" class="inusuariocad">
    <br>
    <input type="email" placeholder="Digite seu E-mail" name="email" id="inemailcad" class="inemailcad">
    <br>
    <input type="text" placeholder="Digite seu Cpf" name="cpf" id="incpfcad" class="incpfcad" onkeyup="formatarCPF(this)">
    <br>
    <input type="password" placeholder="Digite sua senha" name="senha" id="insenhacad" class="insenhacad">
    <br>
    <center>
        <div class="mb-3 mt-3">
            <input class="form-control" type="file" id="infotocad">
        </div>
    </center>
    <input type="hidden" value="U" id="infuncaocad">
    
    <center>
        <div class="alert alert-danger" role="alert" id="erromsg" style="width:260px; display: none;">
    </center>
    <div class="row">
        <div class="col-6">
            <input type="button" value="Voltar" class="buttoncad" onclick="voltarEscolha()">
        </div>
        <div class="col-6">
            <input type="button" value="Cadastrar" class="buttoncad" name="cadastro" id="inbotao" onclick="fazercadastro()">
        </div>
    </div>
    </div>
    <br>
    <h6 style="color: black;">Já possui Cadastro ? <span><a href="login.php" class="aquii">Clique Aqui</a></span></h6>
</form>