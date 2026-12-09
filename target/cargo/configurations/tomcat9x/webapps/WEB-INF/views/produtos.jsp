<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo de Produtos - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/views/_header.jspf" %>

<main class="container">
    <div class="page-header">
        <div>
            <h2>Catálogo de Produtos</h2>
            <p style="color: var(--text-muted); font-size: 0.92rem;">Olá, <strong>${sessionScope.usuarioLogado.nome}</strong>! Selecione os itens para adicionar ao carrinho.</p>
        </div>
        <a href="${pageContext.request.contextPath}/carrinho" class="btn btn-outline">
            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="9" cy="21" r="1"></circle>
                <circle cx="20" cy="21" r="1"></circle>
                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
            </svg>
            <span>Ver Carrinho</span>
        </a>
    </div>

    <div class="products-grid">
        <c:forEach var="p" items="${produtos}">
            <article class="product-card">
                <div>
                    <span class="product-tag">Disponível em estoque</span>
                    <h3>${p.nome}</h3>
                    <p>${p.descricao}</p>
                </div>
                <div>
                    <div class="product-price">
                        <fmt:setLocale value="pt_BR"/>
                        <fmt:formatNumber value="${p.preco}" type="currency"/>
                    </div>
                    <form action="${pageContext.request.contextPath}/carrinho" method="post">
                        <input type="hidden" name="acao" value="adicionar">
                        <input type="hidden" name="produtoId" value="${p.id}">
                        <button type="submit" class="btn" style="width: 100%;">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            <span>Adicionar ao Carrinho</span>
                        </button>
                    </form>
                </div>
            </article>
        </c:forEach>
    </div>
</main>
</body>
</html>
