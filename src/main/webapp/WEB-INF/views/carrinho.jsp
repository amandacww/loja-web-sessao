<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="pt_BR" />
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
        <div>
            <h1>Loja Web</h1>
            <span>Programação para Web I</span>
        </div>
        <nav class="menu">
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a class="ativo" href="${pageContext.request.contextPath}/carrinho">Carrinho <span class="contador">${totalItens}</span></a>
        </nav>
    </div>
</header>

<main class="container secao">
    <div class="titulo-pagina">
        <div>
            <h2>Meu carrinho</h2>
            <p>Gerencie os itens armazenados na sua sessão HTTP.</p>
        </div>
    </div>

    <div class="carrinho-layout">
        <section class="carrinho-produtos">
            <c:choose>
                <c:when test="${empty itens}">
                    <div class="card">
                        <h3>Seu carrinho está vazio</h3>
                        <p>Adicione produtos na vitrine para começar.</p>
                        <a href="${pageContext.request.contextPath}/produtos">Ir para produtos →</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="item" items="${itens}">
                        <article class="item-carrinho">
                            <div class="item-icone"><c:out value="${item.produto.icone}" /></div>
                            <div class="item-info">
                                <h3><c:out value="${item.produto.nome}" /></h3>
                                <span><fmt:formatNumber value="${item.produto.preco}" type="currency" /></span>
                            </div>
                            <div class="quantidade">
                                <span>Quantidade</span>
                                <strong>${item.quantidade}</strong>
                            </div>
                            <div class="subtotal">
                                <span>Subtotal</span>
                                <strong><fmt:formatNumber value="${item.subtotal}" type="currency" /></strong>
                            </div>
                            <button class="btn-remover" type="button" onclick="removerItem(${item.produto.id})">Remover</button>
                        </article>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </section>

        <aside class="resumo">
            <h3>Resumo do pedido</h3>
            <div class="resumo-linha"><span>Itens</span><strong>${totalItens}</strong></div>
            <div class="resumo-linha total">
                <span>Total</span>
                <strong><fmt:formatNumber value="${valorTotal}" type="currency" /></strong>
            </div>
            <a class="btn btn-secundario btn-bloco" href="${pageContext.request.contextPath}/produtos">Continuar comprando</a>
            <c:if test="${not empty itens}">
                <button class="btn btn-perigo btn-bloco" type="button" onclick="limparCarrinho()">Limpar carrinho</button>
            </c:if>
        </aside>
    </div>
</main>

<footer><div class="container">Programação para Web I</div></footer>

<script>
    const contextPath = '${pageContext.request.contextPath}';

    function removerItem(id) {
        fetch(contextPath + '/carrinho/itens?id=' + encodeURIComponent(id), {
            method: 'DELETE'
        }).then(response => {
            if (response.ok) {
                window.location.reload();
            } else {
                alert('Erro ao remover item do carrinho.');
            }
        });
    }

    function limparCarrinho() {
        fetch(contextPath + '/carrinho', {
            method: 'DELETE'
        }).then(response => {
            if (response.ok) {
                window.location.reload();
            } else {
                alert('Erro ao limpar o carrinho.');
            }
        });
    }
</script>
</body>
</html>