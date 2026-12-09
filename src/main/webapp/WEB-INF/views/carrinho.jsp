<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrinho - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header>
    <div class="container">
        <h1>🛍️ Loja Web</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
            <a href="${pageContext.request.contextPath}/logout">Sair (${sessionScope.usuarioLogado.nome})</a>
        </nav>
    </div>
</header>

<main class="container">
    <h2>Seu Carrinho de Compras</h2>

    <c:choose>
        <c:when test="${empty itens}">
            <section class="card" style="padding: 2rem; text-align: center;">
                <p style="margin-bottom: 1rem;">Seu carrinho está vazio no momento.</p>
                <a class="btn" href="${pageContext.request.contextPath}/produtos">Voltar aos Produtos</a>
            </section>
        </c:when>
        <c:otherwise>
            <fmt:setLocale value="pt_BR"/>
            <table style="width: 100%; border-collapse: collapse; background: #fff; margin-bottom: 1.5rem;">
                <thead>
                <tr style="background: #f1f5f9; text-align: left;">
                    <th style="padding: 0.75rem;">Produto</th>
                    <th style="padding: 0.75rem;">Preço Unitário</th>
                    <th style="padding: 0.75rem;">Quantidade</th>
                    <th style="padding: 0.75rem;">Subtotal</th>
                    <th style="padding: 0.75rem;">Ação</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${itens}">
                    <tr style="border-bottom: 1px solid #e2e8f0;">
                        <td style="padding: 0.75rem;">${item.produto.icone} ${item.produto.nome}</td>
                        <td style="padding: 0.75rem;"><fmt:formatNumber value="${item.produto.preco}" type="currency"/></td>
                        <td style="padding: 0.75rem;">${item.quantidade}</td>
                        <td style="padding: 0.75rem;"><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
                        <td style="padding: 0.75rem;">
                            <button type="button" class="btn btn-danger" onclick="removerItem(${item.produto.id})">Remover</button>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem;">
                <h3>Total: <fmt:formatNumber value="${valorTotal}" type="currency"/></h3>
                <div style="display: flex; gap: 0.75rem;">
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/produtos">Continuar Comprando</a>
                    <a class="btn" href="${pageContext.request.contextPath}/checkout">Finalizar Compra</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</main>

<script>
    function removerItem(id) {
        fetch('${pageContext.request.contextPath}/carrinho/itens?id=' + id, {
            method: 'DELETE'
        }).then(response => {
            if (response.ok) {
                window.location.reload();
            } else {
                alert('Não foi possível remover o item.');
            }
        });
    }
</script>
</body>
</html>
