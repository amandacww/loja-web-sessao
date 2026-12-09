<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header>
    <div class="container">
        <h1>🛍️ Loja Web</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/index.jsp">Início</a>
            <a href="${pageContext.request.contextPath}/login">Entrar</a>
        </nav>
    </div>
</header>

<main class="container" style="max-width: 460px; margin-top: 2rem;">
    <section class="card" style="padding: 2rem;">
        <h2 style="margin-bottom: 1rem;">Acesso ao Sistema</h2>

        <c:if test="${not empty erro}">
            <div style="background: #fee2e2; color: #991b1b; padding: 0.75rem; border-radius: 6px; margin-bottom: 1rem;">
                ${erro}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div style="margin-bottom: 1rem;">
                <label for="email" style="display: block; margin-bottom: 0.4rem; font-weight: 600;">E-mail</label>
                <input type="email" id="email" name="email" value="${email}" required
                       placeholder="aluno@ifto.edu.br"
                       style="width: 100%; padding: 0.6rem; border: 1px solid #cbd5e1; border-radius: 6px;">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label for="senha" style="display: block; margin-bottom: 0.4rem; font-weight: 600;">Senha</label>
                <input type="password" id="senha" name="senha" required
                       placeholder="••••••"
                       style="width: 100%; padding: 0.6rem; border: 1px solid #cbd5e1; border-radius: 6px;">
            </div>

            <button type="submit" class="btn" style="width: 100%;">Entrar</button>
        </form>

        <div style="margin-top: 1.5rem; font-size: 0.85rem; color: #475569; background: #f8fafc; padding: 0.75rem; border-radius: 6px;">
            <strong>Credenciais de teste:</strong><br>
            • <code>aluno@ifto.edu.br</code> / <code>123456</code><br>
            • <code>maria@ifto.edu.br</code> / <code>123456</code>
        </div>
    </section>
</main>
</body>
</html>
