<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loja Web - Início</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header>
    <div class="container">
        <h1>🛍️ Loja Web</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <c:choose>
                <c:when test="${not empty sessionScope.usuarioLogado}">
                    <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
                    <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
                    <a href="${pageContext.request.contextPath}/logout">Sair (${sessionScope.usuarioLogado.nome})</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login">Entrar</a>
                </c:otherwise>
            </c:choose>
        </nav>
    </div>
</header>

<main class="container">
    <section class="card" style="text-align: center; padding: 2rem;">
        <h2>Bem-vindo à Loja Web</h2>
        <p style="margin: 1rem 0;">Catálogo integrado com PostgreSQL, controle de sessão, filtros de segurança e checkout transacional.</p>

        <div style="margin: 1.5rem 0; display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
            <c:choose>
                <c:when test="${not empty sessionScope.usuarioLogado}">
                    <a class="btn" href="${pageContext.request.contextPath}/produtos">Ver Catálogo de Produtos</a>
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/carrinho">Ir para o Carrinho</a>
                </c:when>
                <c:otherwise>
                    <a class="btn" href="${pageContext.request.contextPath}/login">Fazer Login para Comprar</a>
                </c:otherwise>
            </c:choose>
        </div>

        <hr style="margin: 1.5rem 0; border: 0; border-top: 1px solid #e2e8f0;">
        <p style="font-size: 0.9rem; color: #64748b;">
            <strong>Aplicação iniciada em:</strong> ${applicationScope.inicioAplicacao} |
            <strong>Sessões ativas:</strong> ${empty applicationScope.sessoesAtivas ? 0 : applicationScope.sessoesAtivas}
        </p>
    </section>
</main>
</body>
</html>
