package br.edu.ifto.web.servlet;

import br.edu.ifto.web.model.ItemCarrinho;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private Map<Integer, ItemCarrinho> obterCarrinho(HttpSession session) {
        Map<Integer, ItemCarrinho> carrinho = (Map<Integer, ItemCarrinho>) session.getAttribute("carrinho");
        if (carrinho == null) {
            carrinho = new LinkedHashMap<>();
            session.setAttribute("carrinho", carrinho);
        }
        return carrinho;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Map<Integer, ItemCarrinho> carrinho = obterCarrinho(session);

        int totalItens = 0;
        double valorTotal = 0.0;

        for (ItemCarrinho item : carrinho.values()) {
            totalItens += item.getQuantidade();
            valorTotal += item.getSubtotal();
        }

        req.setAttribute("itens", carrinho.values());
        req.setAttribute("totalItens", totalItens);
        req.setAttribute("valorTotal", valorTotal);
        req.getRequestDispatcher("/WEB-INF/views/carrinho.jsp").forward(req, resp);
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.removeAttribute("carrinho");
        }
        resp.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}