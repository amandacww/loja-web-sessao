package br.edu.ifto.web.servlet;

import br.edu.ifto.web.model.ItemCarrinho;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Collection;
import java.util.Collections;
import java.util.Map;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {

    @Override
    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Map<Integer, ItemCarrinho> carrinho = (session != null)
                ? (Map<Integer, ItemCarrinho>) session.getAttribute("carrinho")
                : null;

        Collection<ItemCarrinho> itens = (carrinho != null)
                ? carrinho.values()
                : Collections.emptyList();

        double valorTotal = 0.0;
        for (ItemCarrinho item : itens) {
            valorTotal += item.getSubtotal();
        }

        req.setAttribute("itens", itens);
        req.setAttribute("valorTotal", valorTotal);
        req.getRequestDispatcher("/WEB-INF/views/carrinho.jsp").forward(req, resp);
    }
}
