<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrinho - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header class="topo">
    <div class="container topo-conteudo">
        <h1>Loja Web</h1>
        <nav class="menu">
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a class="ativo" href="${pageContext.request.contextPath}/carrinho">Carrinho <span class="contador">${qTotalItens}</span></a>
        </nav>
    </div>
</header>

<main class="container secao">
    <div class="titulo-pagina">

            <h2>Meu carrinho</h2>
        </div>

    <div class="carrinho-layout">
        <section class="carrinho-produtos">

            <c:forEach var="item" items="${car}">
                <article class="item-carrinho">

                    <div class="item-icone">🛒</div>

                    <div class="item-info"><h3>${item.produto.nome}</h3>
                        <span>R$ ${item.produto.preco}</span>
                    </div>

                    <div class="quantidade">
                        <span>Quantidade</span> <strong>${item.quantidade}</strong>
                    </div>

                    <div class="subtotal">
                        <span>Subtotal</span> <strong>R$ ${item.subTotalProduto()}</strong>
                    </div>
                    <button class="btn-remover" type="button" data-id="${item.produto.id}"> Remover</button>
                </article>
            </c:forEach>

        </section>
        <aside class="resumo">
            <h3>Resumo do pedido</h3>
            <div class="resumo-linha">
                <span>Itens</span>
                <strong>${qTotalItens}</strong>
            </div>

            <div class="resumo-linha total">
                <span>Total</span>
                <strong>R$ ${valorT}</strong>
            </div>

            <a class="btn btn-secundario btn-bloco" href="${pageContext.request.contextPath}/produtos"> Continuar comprando </a>
            <button class="btn btn-perigo btn-bloco" type="button" id="limparCarrinho"> Limpar carrinho</button>
        </aside>
    </div>
</main>
<footer>
    <div class="container">Programação para Web I</div>
</footer>
<script src="${pageContext.request.contextPath}/assets/js/carrinho.js"></script>
</body>
</html>
