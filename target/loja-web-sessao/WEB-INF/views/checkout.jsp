<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finalizar Pedido - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/views/_header.jspf" %>
<fmt:setLocale value="pt_BR"/>

<main class="container" style="max-width: 780px;">
    <div class="page-header">
        <h2>Resumo e Confirmação do Pedido</h2>
    </div>

    <div class="card">
        <p style="margin-bottom: 1.25rem; color: var(--text-muted);">
            Cliente: <strong style="color: var(--text-main);">${sessionScope.usuarioLogado.nome}</strong> (${sessionScope.usuarioLogado.email})
        </p>

        <table>
            <thead>
                <tr>
                    <th>Produto</th>
                    <th>Qtd.</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${itensCarrinho}">
                    <tr>
                        <td>${item.produto.nome}</td>
                        <td>${item.quantidade}</td>
                        <td><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem; margin-top: 1rem;">
            <div class="cart-total">Total a Pagar: <fmt:formatNumber value="${totalCarrinho}" type="currency"/></div>
            <div style="display: flex; gap: 0.75rem;">
                <a href="${pageContext.request.contextPath}/carrinho" class="btn btn-outline">Voltar ao Carrinho</a>
                <form action="${pageContext.request.contextPath}/checkout" method="post">
                    <button type="submit" class="btn">Confirmar Pedido</button>
                </form>
            </div>
        </div>
    </div>
</main>
</body>
</html>
