<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Produtos - Loja Web</title>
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
    <h2>Catálogo de Produtos</h2>
    <p style="margin-bottom: 1.5rem; color: #475569;">Olá, <strong>${sessionScope.usuarioLogado.nome}</strong>! Escolha os itens para adicionar ao seu carrinho.</p>

    <div class="grid">
        <c:forEach var="produto" items="${produtos}">
            <article class="card">
                <div class="icone">${produto.icone}</div>
                <h3>${produto.nome}</h3>
                <p>${produto.descricao}</p>
                <p class="preco">
                    <fmt:setLocale value="pt_BR"/>
                    <fmt:formatNumber value="${produto.preco}" type="currency"/>
                </p>
                <form action="${pageContext.request.contextPath}/carrinho/itens" method="post">
                    <input type="hidden" name="id" value="${produto.id}">
                    <button type="submit" class="btn">Adicionar ao Carrinho</button>
                </form>
            </article>
        </c:forEach>
    </div>
</main>
</body>
</html>
