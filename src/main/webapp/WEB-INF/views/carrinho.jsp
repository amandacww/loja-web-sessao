<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrinho de Compras - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/views/_header.jspf" %>
<fmt:setLocale value="pt_BR"/>

<main class="container">
    <div class="page-header">
        <div style="display: flex; align-items: center; gap: 0.65rem;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#1f7a2e" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="9" cy="21" r="1"></circle>
                <circle cx="20" cy="21" r="1"></circle>
                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
            </svg>
            <h2>Seu Carrinho de Compras</h2>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty itensCarrinho}">
            <div class="card" style="text-align: center; padding: 3rem 1.5rem;">
                <p style="color: var(--text-muted); margin-bottom: 1.5rem;">Seu carrinho está vazio no momento.</p>
                <a href="${pageContext.request.contextPath}/produtos" class="btn">Explorar Catálogo</a>
            </div>
        </c:when>
        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th>Produto</th>
                        <th>Preço Unitário</th>
                        <th>Quantidade</th>
                        <th>Subtotal</th>
                        <th>Ação</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${itensCarrinho}">
                        <tr>
                            <td><strong>${item.produto.nome}</strong></td>
                            <td><fmt:formatNumber value="${item.produto.preco}" type="currency"/></td>
                            <td>${item.quantidade}</td>
                            <td><strong><fmt:formatNumber value="${item.subtotal}" type="currency"/></strong></td>
                            <td>
                                <form action="${pageContext.request.contextPath}/carrinho" method="post" style="display: inline;">
                                    <input type="hidden" name="acao" value="remover">
                                    <input type="hidden" name="produtoId" value="${item.produto.id}">
                                    <button type="submit" class="btn btn-danger">Remover</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="cart-footer">
                <div class="cart-total">
                    Total: <fmt:formatNumber value="${totalCarrinho}" type="currency"/>
                </div>
                <div style="display: flex; gap: 0.75rem; flex-wrap: wrap;">
                    <a href="${pageContext.request.contextPath}/produtos" class="btn btn-outline">Continuar Comprando</a>
                    <a href="${pageContext.request.contextPath}/checkout" class="btn">Finalizar Compra</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</body>
</html>
