<form method="POST" action="login.php" class="formCadastro" id="formContainer" enctype="multipart/form-data">
    <h1>Junte-se a nossa Equipe!</h1>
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
    <input type="hidden" value="M" id="infuncaocad">
    <div class="row">
        <div class="col-6">
            <input type="button" value="Voltar" class="buttoncad" onclick="voltarEscolha()">
        </div>
        <div class="col-6">
            <input type="button" value="Cadastrar" class="buttoncad" name="cadastro" data-bs-toggle="modal" data-bs-target="#exampleModal">
        </div>
    </div>
    <div class="alert alert-danger" role="alert" id="erromsg" style="display: none;">
    </div>
    <br>
    <h6 style="color: black;">Já possui Cadastro ? <span><a href="login.php" class="aquii">Clique Aqui</a></span></h6>

    <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title fs-5" id="exampleModalLabel">Termo de Uso de Cadastro para Motoboys - Zipty</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body" style="text-align: start;">
                    <h5>1. Definições</h5>
                    <h6>1.1. Zipty: Plataforma online que conecta motoboys a compradores, com o objetivo de facilitar a entrega de mercadorias.</h6>
                    <h6>1.2. Motoboy: Profissional cadastrado na Zipty para realizar entregas de mercadorias compradas através da plataforma.</h6>
                    <h6>1.3. Mercadoria: Produtos comprados pelos usuários da Zipty e que devem ser entregues aos compradores pelo motoboy.</h6>
                    <h5>2. Requisitos para Cadastro</h5>
                    <h6>2.1. Para se cadastrar na Zipty, o motoboy deve ter, no mínimo, 18 anos de idade, possuir habilitação válida para condução de motocicletas e estar com a documentação de sua motocicleta regularizada. </h6>
                    <h6>2.2. O motoboy deve possuir uma bag própria para transporte de mercadorias, com capacidade máxima de 12 kg.</h6>
                    <h5>3. Responsabilidades do Motoboy</h5>
                    <h6>3.1. O motoboy é responsável por transportar as mercadorias de forma segura, garantindo que não haja danos ou extravios durante o transporte.</h6>
                    <h6>3.2. É estritamente proibido o transporte de mercadorias que excedam o limite de 12 kg em uma única entrega.</h6>
                    <h6>3.3. O motoboy deve seguir todas as normas de trânsito vigentes, bem como adotar práticas seguras de condução, visando a integridade da mercadoria e a segurança no trânsito.</h6>
                    <h5>4. Remuneração</h5>
                    <h6>4.1. O motoboy receberá uma remuneração equivalente a 3% do valor de cada produto entregue ao comprador.</h6>
                    <h6>4.2. Os pagamentos serão realizados semanalmente, mediante a confirmação das entregas realizadas com sucesso.</h6>
                    <h6>5. Regras de Segurança</h5>
                    <h6>5.1. O motoboy deve utilizar equipamentos de segurança, incluindo capacete, luvas, jaqueta e botas apropriadas, durante a execução de todas as entregas.</h6>
                    <h6>5.2. É proibido transportar mercadorias em situações de risco, como em vias alagadas ou sob condições meteorológicas extremas, que possam comprometer a segurança do motoboy e da mercadoria.</h6>
                    <h6>5.3. O motoboy deve realizar a verificação prévia das condições de sua motocicleta, assegurando-se de que os freios, pneus, luzes e demais componentes essenciais estão em perfeito funcionamento antes de cada entrega.</h6>
                    <h5>6. Penalidades</h5>
                    <h6>6.1. Em caso de descumprimento de qualquer cláusula deste Termo de Uso, o motoboy poderá ser penalizado com advertências, suspensão ou até mesmo o cancelamento definitivo do cadastro na plataforma.</h6>
                    <h5>7. Disposições Finais</h5>
                    <h6>7.1. Ao se cadastrar na Zipty, o motoboy declara ter lido, compreendido e aceito integralmente os termos e condições aqui estabelecidos.</h6>
                    <h6>7.2. A Zipty reserva-se o direito de alterar este Termo de Uso a qualquer momento, sendo de responsabilidade do motoboy manter-se informado sobre as atualizações realizadas.</h6>
                    <h6>7.3. Este Termo de Uso entra em vigor na data de seu aceite pelo motoboy no momento do cadastro na plataforma.</h6>
                </div>
                <div class="modal-footer">
                    <input type="button" value="Discordo" class="buttoncad" name="cadastro" data-bs-dismiss="modal">
                    <input type="button" value="Concordo" class="buttoncad" name="cadastro" id="inbotao" onclick="fazercadastro()">
                </div>
            </div>
        </div>
    </div>
</form>