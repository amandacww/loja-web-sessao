<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
<%@ include file="/WEB-INF/views/_header.jspf" %>
<fmt:setLocale value="pt_BR"/>

<main class="container" style="max-width: 640px;">
    <section class="card" style="border-top: 4px solid var(--ifto-green); text-align: center;">
        <div class="alert-success">
            <strong>Pedido registrado com sucesso no banco de dados!</strong>
        </div>
        <h2 style="color: var(--ifto-green-dark); margin-bottom: 0.5rem;">Pedido #${pedido.id}</h2>
        <p style="color: var(--text-muted); margin-bottom: 1.5rem;">
            Valor total confirmado: <strong style="color: var(--text-main);"><fmt:formatNumber value="${pedido.total}" type="currency"/></strong>
        </p>
        <div style="display: flex; justify-content: center; gap: 0.75rem; flex-wrap: wrap;">
            <a href="${pageContext.request.contextPath}/produtos" class="btn">Continuar Comprando</a>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline">Voltar ao Início</a>
        </div>
    </section>
</main>
</body>
</html>
