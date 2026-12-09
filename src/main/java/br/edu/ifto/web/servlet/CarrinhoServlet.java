package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.ProdutoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Produto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet("/carrinho/itens")
public class CarrinhoItemServlet extends HttpServlet {
    private ProdutoDAO produtoDAO;

    @Override
    public void init() {
        this.produtoDAO = new ProdutoDAO();
    }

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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        String qtdParam = req.getParameter("quantidade");

        if (idParam == null || idParam.isBlank()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Parâmetro 'id' é obrigatório.");
            return;
        }

        int id;
        int quantidade = 1;
        try {
            id = Integer.parseInt(idParam);
            if (qtdParam != null && !qtdParam.isBlank()) {
                quantidade = Math.max(1, Integer.parseInt(qtdParam));
            }
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Parâmetros numéricos inválidos.");
            return;
        }

        Produto produto;
        try {
            produto = produtoDAO.buscarPorId(id);
        } catch (SQLException e) {
            throw new ServletException("Erro ao buscar produto no PostgreSQL.", e);
        }

        if (produto == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Produto não encontrado.");
            return;
        }

        HttpSession session = req.getSession();
        Map<Integer, ItemCarrinho> carrinho = obterCarrinho(session);

        ItemCarrinho itemExistente = carrinho.get(id);
        if (itemExistente != null) {
            itemExistente.incrementarQuantidade(quantidade);
        } else {
            carrinho.put(id, new ItemCarrinho(produto, quantidade));
        }

        resp.sendRedirect(req.getContextPath() + "/carrinho");
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isBlank()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Query parameter 'id' é obrigatório.");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID inválido.");
            return;
        }

        HttpSession session = req.getSession(false);
        if (session != null) {
            Map<Integer, ItemCarrinho> carrinho = obterCarrinho(session);
            carrinho.remove(id);
        }

        resp.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}
