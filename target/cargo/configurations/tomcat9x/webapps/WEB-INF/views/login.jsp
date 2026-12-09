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
<%@ include file="/WEB-INF/views/_header.jspf" %>

<main class="container" style="max-width: 440px;">
    <section class="card" style="padding: 0; overflow: hidden;">
        <div style="background-color: var(--ifto-green-soft); border-bottom: 1px solid var(--border); padding: 1.35rem 1.75rem;">
            <h2 style="color: var(--ifto-green-dark); font-size: 1.3rem;">Acesso ao Sistema</h2>
            <p style="color: var(--text-muted); font-size: 0.88rem; margin-top: 0.2rem;">Informe suas credenciais para acessar o catálogo.</p>
        </div>

        <div style="padding: 1.75rem;">
            <c:if test="${not empty erro}">
                <div class="alert-error">${erro}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div style="margin-bottom: 1rem;">
                    <label for="email" style="display: block; margin-bottom: 0.4rem; font-weight: 600; font-size: 0.9rem;">E-mail</label>
                    <input type="email" id="email" name="email" value="${email}" required
                           placeholder="aluno@ifto.edu.br"
                           style="width: 100%; padding: 0.65rem; border: 1px solid var(--border); border-radius: 6px; font-size: 0.95rem;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label for="senha" style="display: block; margin-bottom: 0.4rem; font-weight: 600; font-size: 0.9rem;">Senha</label>
                    <input type="password" id="senha" name="senha" required
                           placeholder="••••••"
                           style="width: 100%; padding: 0.65rem; border: 1px solid var(--border); border-radius: 6px; font-size: 0.95rem;">
                </div>

                <button type="submit" class="btn" style="width: 100%;">Entrar</button>
            </form>

            <div style="margin-top: 1.5rem; font-size: 0.84rem; color: var(--text-muted); background: var(--bg-page); padding: 0.85rem; border-radius: 6px; border: 1px solid var(--border);">
                <strong style="color: var(--ifto-green-dark);">Credenciais de teste:</strong><br>
                aluno@ifto.edu.br / 123456<br>
                amanda@ifto.edu.br / 123456
            </div>
        </div>
    </section>
</main>
</body>
</html>
