
if (document.getElementById('inusuario')) {
    document.getElementById('inusuario').focus();
}




function mostrarprocessando() {
    var divprocessando = document.createElement('div');
    divprocessando.id = "processandodiv";
    divprocessando.style.position = "fixed";
    divprocessando.style.top = "50%";
    divprocessando.style.left = "50%";
    divprocessando.style.transform = 'translate(-50%, -50%)';
    divprocessando.innerHTML = '<img src="./img/processando.gif" width="150px" alt="carregando" title="carregando">';
    document.body.appendChild(divprocessando);
}
function esconderprocessando() {
    var divprocessando = document.getElementById('processandodiv');
    if (divprocessando) {
        document.body.removeChild(divprocessando);
    }
}

function fazerlogin() {
    var email = document.getElementById('inemail').value;
    var senha = document.getElementById('insenha').value;
    var erromsg = document.getElementById('erromsg');
    var qntdsenha = senha.length;
    if (email === "" && senha === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'email e senha vazios, por favor preencha os campos.';
        return;
    }
    if (email === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'email vazio, por favor preencha o campo.';
        return;
    }
    if (senha === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'Senha vazia, por favor preencha o campo.';
        return;
    }
    if (qntdsenha < 8) {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'Senha deve conter no minimo 8 digitos.';
        return;

    }

    mostrarprocessando();

    fetch('logar.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'email=' + encodeURIComponent(email) + "&senha=" + encodeURIComponent(senha),
    })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            if (data.success) {

                erromsg.classList.remove('alert-danger');
                erromsg.classList.add('alert-success');
                erromsg.innerHTML = data.message;
                erromsg.style.display = 'block';
                setTimeout(function () {
                    esconderprocessando();
                    window.location.href = 'ini.php'
                    erromsg.style.display = 'none';
                }, 800);

            } else {

                esconderprocessando();
                erromsg.classList.remove('alert-success');
                erromsg.classList.add('alert-danger');
                erromsg.style.display = 'block';
                erromsg.innerHTML = data.message;
            }
        })
        .catch(error => {
            console.error('Erro na requisição', error)
        });
}


function fazercadastro() {
    var usuario = document.getElementById('inusuariocad').value;
    var senha = document.getElementById('insenhacad').value;
    var cpf1 = document.getElementById('incpfcad').value;
    var email = document.getElementById('inemailcad').value;
    var funcao = document.getElementById('infuncaocad').value;
    var erromsg = document.getElementById('erromsg');
    var foto;
    var cpfValido = true;
    if (document.getElementById("infotocad").files.length == 0) {
        if (funcao == "M") {
            foto = "fotomoto.png";
        } else {
            foto = "fotouser.png";
        }
    } else {
        foto = document.getElementById("infotocad").files[0];
    }

    if (cpf1.length < 14) {
        cpfValido = false;
    } else {
        var cpf = cpf1.replace(/[^\d]/g, '');

        if (/^(\d)\1{10}$/.test(cpf)) {
            cpfValido = false;
        } else {
            var soma1 = parseInt(cpf[0]) * 10 + parseInt(cpf[1]) * 9 + parseInt(cpf[2]) * 8 + parseInt(cpf[3]) * 7 + parseInt(cpf[4]) * 6 + parseInt(cpf[5]) * 5 + parseInt(cpf[6]) * 4 + parseInt(cpf[7]) * 3 + parseInt(cpf[8]) * 2;
            var resto1 = soma1 % 11;
            var d1 = (resto1 < 2) ? 0 : 11 - resto1;

            var soma2 = parseInt(cpf[0]) * 11 + parseInt(cpf[1]) * 10 + parseInt(cpf[2]) * 9 + parseInt(cpf[3]) * 8 + parseInt(cpf[4]) * 7 + parseInt(cpf[5]) * 6 + parseInt(cpf[6]) * 5 + parseInt(cpf[7]) * 4 + parseInt(cpf[8]) * 3 + d1 * 2;
            var resto2 = soma2 % 11;
            var d2 = (resto2 < 2) ? 0 : 11 - resto2;

            cpfValido = cpfValido && (parseInt(cpf[9]) === d1 && parseInt(cpf[10]) === d2);
        }
    }


    var qntdsenha = senha.length;

    if (usuario === "" && senha === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'usuario e senha vazios, por favor preencha os campos.';
        return;
    }
    if (usuario === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'usuario vazio, por favor preencha o campo.';
        return;
    }
    if (senha === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'Senha vazia, por favor preencha o campo.';
        return;
    }
    if (qntdsenha < 8) {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'Senha deve conter no minimo 8 digitos.';
        return;
    }
    if (cpf1 === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'cpf vazio, por favor preencha o campo.';
        return;
    }
    if (!cpfValido) {
        erromsg.textContent = 'O CPF deve ser real.';
        erromsg.style.display = 'block';
        erromsg.classList.add('alert-danger');
        return;
    }
    if (email === "") {
        erromsg.style.display = 'block';
        erromsg.innerHTML = 'email vazio, por favor preencha o campo.';
        return;
    }
    const formdata = new FormData();
    formdata.append("foto", foto);
    formdata.append("funcao", funcao);
    formdata.append("usuario", usuario);
    formdata.append("senha", senha);
    formdata.append("cpf", cpf1);
    formdata.append("email", email);
    mostrarprocessando();

    fetch('cadastro.php', {
        method: 'POST',
        body: formdata,
    })

        .then(response => response.json())
        .then(data => {
            console.log(data)
            if (data.success) {

                erromsg.classList.remove('alert-danger');
                erromsg.classList.add('alert-success');
                erromsg.innerHTML = data.message;
                erromsg.style.display = 'block';
                setTimeout(function () {
                    esconderprocessando();
                    window.location.href = 'login.php'
                    erromsg.style.display = 'none';
                }, 800);

            } else {

                esconderprocessando();
                erromsg.classList.remove('alert-success');
                erromsg.classList.add('alert-danger');
                erromsg.style.display = 'block';
                erromsg.innerHTML = data.message;
            }
        })
        .catch(error => {
            console.error('Erro na requisição', error)
        });
}



function carregarConteudo(controle) {
    // Clear any existing intervals
    if (intervalId) {
        clearInterval(intervalId);
        intervalId = null;
    }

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
        if (controle == 'listarmotoboys') {
            intervalId = setInterval(function () {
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
            }, 2000);
        } else {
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
}


function escolhervalor() {
    var peso = document.getElementById("idpesoadd").value;
    var valorInputFalso = document.getElementById("idvaloraddfalso");
    var valorInput = document.getElementById("idvaloradd");
    var novoValor;

    if (peso < 1000) {
        novoValor = 3;
    } else if (peso < 3000) {
        novoValor = 5;
    } else if (peso < 8000) {
        novoValor = 9;
    } else {
        novoValor = 12;
    }

    valorInput.value = novoValor;
    valorInputFalso.value = novoValor;
}


function adicionarTabela(modaladd, btnAdicionar, tipoAdd, formTipo, controle, foto, fotoinput) {
    
    const submitHandler = function (event) {
        
        event.preventDefault();
        btnAdicionar.disabled = true;
        var form = event.target;
        var formData = new FormData(form);
        
        formData.append('controle', tipoAdd);
        if (foto) {
            var fileinput = document.getElementById(fotoinput);
            if (fileinput && fileinput.files.length > 0) {
                console.log(fileinput.files[0]);
                formData.append('foto', fileinput.files[0]);
            }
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
                    if (controle){
                        carregarConteudo(controle);
                    }
                    
                } else {
                    alert(data.message);
                }
                btnAdicionar.disabled = false;
            })
            .catch(error => {
                console.error('Erro na requisição:', error);
                btnAdicionar.disabled = false;
            });
    };
    if (modaladd){
        modaladd.addEventListener('shown.bs.modal', () => {
            formTipo.removeEventListener('submit', submitHandler);
            formTipo.addEventListener('submit', submitHandler);
        });
    } else {
        formTipo.removeEventListener('submit', submitHandler);
        formTipo.addEventListener('submit', submitHandler);
    }
    
}

function modaladd(nomemodal1, nome_formulario1, btnAdicionar1, controle1, controle2, foto1, fotoinput1) {
    const modalElement = document.getElementById(nomemodal1);
    const formElement = document.getElementById(nome_formulario1);
    const btnElement = document.getElementById(btnAdicionar1);

    if (formElement && btnElement) {
        adicionarTabela(modalElement, btnElement, controle1, formElement, controle2, foto1, fotoinput1);
    }
}

modaladd('modaladdproduto', 'formulario_adicionar_produto', 'btnadicionarproduto', 'produtoadd', 'listarprodutos', true, 'modalAddFoto');
modaladd('modalaceitarcodigo', 'formulario_confirmar_codigo', 'btnconfirmarpedido', 'pedidoconfirmar', 'listarpedidos', false, '');
modaladd('', 'formulario_adicionar_denuncia', 'btnadicionardenuncia', 'fazerdenuncia', 'listarpedidos', false, '');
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
                if (controle2) {
                    carregarConteudo(controle2);
                }

                location.reload();
            } else {
                alert(data.message);
            }
        })
        .catch(error => {
            console.error('Erro na requisição:', error);
        });
};


function abrirFecharModal(nomeModal, abrirOuFechar) {
    var modal = new bootstrap.Modal(document.getElementById(nomeModal));

    if (abrirOuFechar === 'A') {
        modal.show();
    } else {
        modal.hide();
    }
}

function abrirModalPedido(idpedido, endereco, motoboy, previsao, formacompra, preco, status) {

    var pedidoendereco = document.getElementById('idenderecoedit');
    var pedidomotoboy = document.getElementById('idmotoboyedit');
    var pedidoprevisao = document.getElementById('idprevisaoedit');
    var pedidoformacompra = document.getElementById('idformacompraedit');
    var pedidopreco = document.getElementById('idprecoedit');
    var pedidostatus = document.getElementById('idstatusedit');

    pedidoendereco.innerHTML = endereco;
    pedidomotoboy.innerHTML = motoboy;
    pedidoprevisao.innerHTML = previsao;
    if (formacompra == "D"){
        formacompra = "Dinheiro";
    } else {
        formacompra = "Cartao";
    }
    pedidoformacompra.innerHTML = formacompra;
    pedidopreco.innerHTML = "R$ " + preco;
    if (status == "A"){
        status = "Pedido aceito";
    } else {
        status = "Pendente"
    } 
    pedidostatus.innerHTML = status;
    document.getElementById('idpedidoedit').value = idpedido;

    abrirFecharModal('modalSettingsPedidos', 'A');
}
function abrirModalPedidoMotoboy(numeropedido, enderecopedido, tempoentregapedido, pesopedido, motoboy, usuario) {

    var pedidonumeropedido = document.getElementById('idnumeropedido');
    var pedidoenderecopedido = document.getElementById('idenderecopedido');
    var pedidotempoentregapedido = document.getElementById('idtempoentregapedido');
    var pedidopesopedido = document.getElementById('idpesopedido');
    var pedidoprodutopedido = document.getElementById('idprodutopedido');
    var tituloidpedido = document.getElementById('tituloidpedido');
    var pedidoescondido = document.getElementById('pedidoescondido');
    
    var idmotoboypedido = document.getElementById('idmotoboypedido');
    var idusuariopedido = document.getElementById('idusuariopedido');

    pedidonumeropedido.value = numeropedido;
    pedidoenderecopedido.value = enderecopedido;
    pedidotempoentregapedido.value = tempoentregapedido;
    pedidopesopedido.value = pesopedido;
    tituloidpedido.innerHTML = numeropedido;
    pedidoescondido.value = numeropedido;
    if (idmotoboypedido){
        idmotoboypedido.value = motoboy;
    } 
    if (idusuariopedido){
        idusuariopedido.value = usuario;
    }
   
    abrirFecharModal('modalVerMais', 'A');
}
function abrirModalMapa(endereco) {
    var modal = new bootstrap.Modal(document.getElementById('modalMapa'));
    var containermapa = document.getElementById("container-mapa");
    modal.show();

    fetch('abrirmapa.php', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'endereco=' + encodeURIComponent(endereco),
    })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                containermapa.innerHTML = '<img src="' + data.mapUrl + '" alt="Mapa">';
            } else {
                containermapa.innerHTML = '<p>' + data.message + '</p>';
            }
        })
        .catch(error => {
            console.error('Erro na requisição:', error);
            containermapa.innerHTML = '<p>Erro ao carregar o mapa.</p>';
        });
}
function abrirModalConfirmar(pedido) {
    var modal = new bootstrap.Modal(document.getElementById('modalaceitarcodigo'));
    var idpedido = document.getElementById("idpedidoconfirmar");
    idpedido.value = pedido;
    modal.show();

}
function editarFormulario(formularioEditar, elementoEdit, listarElemento, foto, fotoinput) {
    console.log("Editar formulario feito");
    if (document.getElementById(formularioEditar)) {
        document.getElementById(formularioEditar).addEventListener('submit', function (event) {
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


}
editarFormulario('formularioEditarUsuario', 'editusuario', 'listarusuarios');
editarFormulario('formulario_aceitar_pedido', 'aceitarpedido', 'listarusuarios');
function barraDePesquisa() {

    var input, filter, tbody, tr, id, i;
    input = document.getElementById("idcarropesquisado");
    filter = input.value.toUpperCase();
    tbody = document.getElementById("meumenu");
    tr = tbody.getElementsByTagName("tr");
    console.log(tr);

    for (i = 0; i < tr.length; i++) {

        id = tr[i].getElementsByTagName("span")[0];

        modelo = tr[i].getElementsByTagName("span")[2];

        if (id.innerHTML.toUpperCase().indexOf(filter) > -1) {

            tr[i].style.display = "";

        } else {
            if (modelo.innerHTML.toUpperCase().indexOf(filter) > -1) {
                tr[i].style.display = "";

            } else {

                tr[i].style.display = "none";

            }
        }

    }
}
function barraDePesquisaCliente() {

    var input, filter, tbody, tr, id, i;
    input = document.getElementById("idcarropesquisado");
    filter = input.value.toUpperCase();
    tbody = document.getElementById("meumenu");
    tr = tbody.getElementsByTagName("tr");
    console.log(tr);

    for (i = 0; i < tr.length; i++) {

        id = tr[i].getElementsByTagName("span")[0];

        modelo = tr[i].getElementsByTagName("span")[1];

        if (id.innerHTML.toUpperCase().indexOf(filter) > -1) {

            tr[i].style.display = "";

        } else {
            if (modelo.innerHTML.toUpperCase().indexOf(filter) > -1) {
                tr[i].style.display = "";

            } else {

                tr[i].style.display = "none";

            }
        }

    }
}
function barraDePesquisaVendas() {
    var input, filter, produtos, divs, span, i, countVisible;
    input = document.getElementById("idprodutopesquisar");
    filter = input.value.toUpperCase();
    produtos = document.getElementById("meumenu");
    divs = produtos.getElementsByClassName("produto-item");

    countVisible = 0;

    for (i = 0; i < divs.length; i++) {
        span = divs[i].getElementsByTagName("span")[0];
        if (span && span.innerHTML.toUpperCase().indexOf(filter) > -1) {
            divs[i].style.display = "";
            countVisible++;
        } else {
            divs[i].style.display = "none";
        }
    }

    var mensagemNaoEncontrado = document.getElementById("mensagemNaoEncontrado");
    if (countVisible === 0) {
        mensagemNaoEncontrado.style.display = "block";
    } else {
        mensagemNaoEncontrado.style.display = "none";
    }
}
function formatarCPF(input) {
    var value = input.value.replace(/\D/g, '');

    if (value.length > 11) {
        value = value.slice(0, 11);
    }

    if (value.length <= 11) {
        value = value.replace(/(\d{3})(\d)/, "$1.$2");
        value = value.replace(/(\d{3})(\d)/, "$1.$2");
        value = value.replace(/(\d{3})(\d{1,2})$/, "$1-$2");
    }

    input.value = value;
}
function verificarcep(input) {
    // Remove todos os caracteres não numéricos
    var cleaned = input.value.replace(/\D/g, '');

    // Verifica se o CEP possui mais de 5 dígitos e aplica a máscara XXXXX-XXX
    if (cleaned.length > 5) {
        cleaned = cleaned.substring(0, 5) + '-' + cleaned.substring(5, 8);
    }

    // Atualiza o valor do input com o CEP formatado
    input.value = cleaned;
}