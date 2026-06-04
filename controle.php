<?php
// session_start();
include_once 'config/conexao.php';
include_once 'config/constantes.php';
include_once 'func/funcoes.php';
$conn = conectar();

$dados = filter_input_array(INPUT_POST, FILTER_DEFAULT);
$acao = filter_input(INPUT_POST, 'acao', FILTER_SANITIZE_STRING);
$acaoid = filter_input(INPUT_POST, 'acaoid', FILTER_SANITIZE_NUMBER_INT);
$controle = filter_input(INPUT_POST, 'controle', FILTER_SANITIZE_STRING);
$controleGet = filter_input(INPUT_GET, 'controleGet', FILTER_SANITIZE_STRING);

switch ($acao) {
}

switch ($controle) {
    default:
?>
        <h1>ERROR 404</h1>
<?php
        break;
    case 'entregaadd':
        include_once 'entregaadd.php';
        break;
    case 'cadastroempresa':
        include_once 'cadastrarempresa.php';
        break;
    case 'cadastrocliente':
        include_once 'cadastrarcliente.php';
        break;
    case 'cadastromotoboy':
        include_once 'cadastrarmotoboy.php';
        break;
    case 'clientes':
        include_once 'listarclientes.php';
        break;
    case 'listarusuarios':
        include_once 'listarclientes.php';
        break;
    case 'listarmotoboys':
        include_once 'listarmotoboys.php';
        break;
    case 'listarnegocios':
        include_once 'listarnegocios.php';
        break;
    case 'editusuario':
        include_once 'editarusuario.php';
        break;
    case 'delusuario':
        include_once 'deletarusuario.php';
        break;
    case 'listarprodutos':
        include_once 'listarprodutos.php';
        break;
    case 'editproduto':
        include_once 'editarproduto.php';
        break;
    case 'delproduto':
        include_once 'deletarproduto.php';
        break;
    case 'produtoadd':
        include_once 'produtoadd.php';
        break;
    case 'delprodutocarrinho':
        include_once 'carrinhoproddel.php';
        break;
    case 'contaAlt':
        include_once 'contaAlt.php';
        break;
    case 'senhaAlt':
        include_once 'senhaAlt.php';
        break;
    case 'carrinhocomprar':
        include_once 'comprarcarrinho.php';
        break;
    case 'listarpedidos':
        include_once 'pedidosgerais.php';
        break;
    case 'listarPedidosMoto':
        include_once 'pedidosmotoboy.php';
        break;
    case 'listarFinalizados':
        include_once 'pedidosfinalizados.php';
        break;
    case 'aceitarpedido':
        include_once 'aceitarpedido.php';
        break;
    case 'pedidoconfirmar':
        include_once 'pedidoconfirmar.php';
        break;
    case 'deletarpedido':
        include_once 'deletarpedido.php';
        break;
    case 'listardenuncias':
        include_once 'listardenuncias.php';
        break;
    case 'fazerdenuncia':
        include_once 'denunciaadd.php';
        break;
}

?>