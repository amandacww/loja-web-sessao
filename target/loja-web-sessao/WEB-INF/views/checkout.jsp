<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - Loja Web</title>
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

<main class="container" style="max-width: 720px;">
    <h2>Resumo do Pedido (Checkout)</h2>

    <c:if test="${not empty erro}">
        <div style="background: #fee2e2; color: #991b1b; padding: 0.75rem; border-radius: 6px; margin-bottom: 1rem;">
            ${erro}
        </div>
    </c:if>

    <section class="card" style="padding: 1.5rem; margin-bottom: 1.5rem;">
        <p style="margin-bottom: 1rem;"><strong>Cliente:</strong> ${sessionScope.usuarioLogado.nome} (${sessionScope.usuarioLogado.email})</p>

        <fmt:setLocale value="pt_BR"/>
        <table style="width: 100%; border-collapse: collapse; margin-bottom: 1rem;">
            <thead>
            <tr style="background: #f1f5f9; text-align: left;">
                <th style="padding: 0.6rem;">Produto</th>
                <th style="padding: 0.6rem;">Qtd</th>
                <th style="padding: 0.6rem;">Unitário</th>
                <th style="padding: 0.6rem;">Subtotal</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${itens}">
                <tr style="border-bottom: 1px solid #e2e8f0;">
                    <td style="padding: 0.6rem;">${item.produto.icone} ${item.produto.nome}</td>
                    <td style="padding: 0.6rem;">${item.quantidade}</td>
                    <td style="padding: 0.6rem;"><fmt:formatNumber value="${item.produto.preco}" type="currency"/></td>
                    <td style="padding: 0.6rem;"><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <h3 style="text-align: right; margin-top: 1rem;">
            Total a Pagar: <fmt:formatNumber value="${valorTotal}" type="currency"/>
        </h3>
    </section>

    <div style="display: flex; justify-content: space-between; gap: 1rem;">
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/carrinho">Voltar ao Carrinho</a>
        <form action="${pageContext.request.contextPath}/pedidos" method="post">
            <button type="submit" class="btn">Confirmar Pedido</button>
        </form>
    </div>
</main>
</body>
</html>
