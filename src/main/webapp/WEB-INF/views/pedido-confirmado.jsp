<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pedido Confirmado - Loja Web</title>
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
    <section class="card" style="padding: 2rem; text-align: center;">
        <div style="font-size: 3rem; margin-bottom: 0.5rem;">✅</div>
        <h2>Pedido #${pedidoId} Confirmado!</h2>
        <p style="margin: 0.75rem 0 1.5rem; color: #475569;">
            Obrigado pela compra, <strong>${sessionScope.usuarioLogado.nome}</strong>. Seu pedido foi registrado no PostgreSQL com sucesso e seu carrinho foi esvaziado.
        </p>

        <fmt:setLocale value="pt_BR"/>
        <table style="width: 100%; border-collapse: collapse; margin-bottom: 1.5rem; text-align: left;">
            <thead>
            <tr style="background: #f1f5f9;">
                <th style="padding: 0.6rem;">Produto</th>
                <th style="padding: 0.6rem;">Qtd</th>
                <th style="padding: 0.6rem;">Subtotal</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${itens}">
                <tr style="border-bottom: 1px solid #e2e8f0;">
                    <td style="padding: 0.6rem;">${item.produto.icone} ${item.produto.nome}</td>
                    <td style="padding: 0.6rem;">${item.quantidade}</td>
                    <td style="padding: 0.6rem;"><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <h3 style="margin-bottom: 1.5rem;">Valor Total: <fmt:formatNumber value="${valorTotal}" type="currency"/></h3>

        <a class="btn" href="${pageContext.request.contextPath}/produtos">Voltar ao Catálogo</a>
    </section>
</main>
</body>
</html>
