let photo = document.getElementById('imgPhoto');
let phota = document.getElementById('imgPhota');
let file = document.getElementById('flImage');

phota.addEventListener('click', () => {
    file.click();
});

photo.addEventListener('click', () => {
    file.click();
});

file.addEventListener('change', (event) => {


    let reader = new FileReader();

    reader.onload = () => {
        photo.src = reader.result;
    }

    reader.readAsDataURL(file.files[0]);
});



document.getElementById("salvei").addEventListener('submit', function (event) {
    event.preventDefault();
    
    var cpf1 = document.getElementById("cpf").value;
    var cartao = document.getElementById("cartao").value;
    var cvc = document.getElementById("cvc").value;
    var validade = document.getElementById("validade").value;
    var errorMsg = document.getElementById('erromsg');
    var cpfValido = true;
    
    errorMsg.style.display = 'none';
    errorMsg.classList.remove('alert-danger', 'alert-success');
    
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

    if (!cpfValido) {
        errorMsg.textContent = 'O CPF deve ser real.';
        errorMsg.style.display = 'block';
        errorMsg.classList.add('alert-danger');
    } else if ((cartao.length < 19) && (cartao.length != 0)) {
        errorMsg.textContent = 'O cartão deve ter pelo menos 19 dígitos.';
        errorMsg.style.display = 'block';
        errorMsg.classList.add('alert-danger');
    } else if (cvc.length < 3 && cvc.length != 0) {
        errorMsg.textContent = 'O CVC deve ter pelo menos 3 dígitos.';
        errorMsg.style.display = 'block';
        errorMsg.classList.add('alert-danger');
    } else if (validade.length < 5 && validade.length != 0) {
        errorMsg.textContent = 'A validade deve ter pelo menos 5 dígitos.';
        errorMsg.style.display = 'block';
        errorMsg.classList.add('alert-danger');
    } else {
        errorMsg.textContent = 'Dados validados com sucesso!';
        errorMsg.style.display = 'block';
        errorMsg.classList.add('alert-success');
        
        // Envia o formulário
        var formData = new FormData(this);
        var fileinput = document.getElementById("flImage");
        if (fileinput.files.length > 0) {
            formData.append('flImage', fileinput.files[0]);
        }
        formData.append('controle', 'contaAlt');

        fetch('controle.php', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            if (data.success) {
                alert(data.message);
            } else {
                alert(data.message);
            }
        })
        .catch(error => {
            console.error('Erro na requisição', error);
        });
    }
});




document.getElementById("frmEdtuser").addEventListener('submit', function (event) {
    event.preventDefault();

    var formData = new FormData(this);
    formData.append('controle', 'senhaAlt');
    console.log(formData);
    fetch('controle.php', {
        method: 'POST',
        body: formData
    })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            if (data.success) {
                atualizar();
                alert(data.message);

            } else {
                alert(data.message);
                atualizar();
            }
        })
        .catch(error => {
            console.error('Erro na requisição', error);
        });
})

document.getElementById("editarFuncao").addEventListener('submit', function (event) {
    event.preventDefault();

    var formData = new FormData(this);
    formData.append('controle', 'funcaoAlt');
    console.log(formData);
    fetch('controle.php', {
        method: 'POST',
        body: formData
    })
        .then(response => response.json())
        .then(data => {
            console.log(data);
            if (data.success) {
                atualizar();
                alert(data.message);

            } else {
                alert(data.message);
                atualizar();
            }
        })
        .catch(error => {
            console.error('Erro na requisição', error);
        });
})

function atualizar() {
    setTimeout(function () {
        window.location.reload(1);
    }, 100);
}

