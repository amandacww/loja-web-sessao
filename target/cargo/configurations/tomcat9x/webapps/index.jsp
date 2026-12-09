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
<%@ include file="/WEB-INF/views/_header.jspf" %>

<main class="container">
    <section class="card hero-card">
        <h2>Bem-vindo à Loja Web</h2>
        <p>Catálogo integrado com PostgreSQL, controle de sessão, filtros de segurança e checkout transacional.</p>

        <div class="hero-actions">
            <c:choose>
                <c:when test="${not empty sessionScope.usuarioLogado}">
                    <a href="${pageContext.request.contextPath}/produtos" class="btn">Ver Catálogo de Produtos</a>
                    <a href="${pageContext.request.contextPath}/carrinho" class="btn btn-outline">
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="9" cy="21" r="1"></circle>
                            <circle cx="20" cy="21" r="1"></circle>
                            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                        </svg>
                        <span>Ir para o Carrinho</span>
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn">Fazer Login para Comprar</a>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="status-bar">
            <strong>Aplicação iniciada em:</strong> ${applicationScope.dataInicializacao}
             | 
            <strong>Sessões ativas:</strong> ${applicationScope.sessoesAtivas}
        </div>
    </section>
</main>
</body>
</html>
