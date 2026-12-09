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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {

    private final ProdutoDAO produtoDAO = new ProdutoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processarRequisicao(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processarRequisicao(req, resp);
    }

    @SuppressWarnings("unchecked")
    private void processarRequisicao(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        List<ItemCarrinho> carrinho = (List<ItemCarrinho>) session.getAttribute("carrinho");
        if (carrinho == null) {
            carrinho = new ArrayList<>();
            session.setAttribute("carrinho", carrinho);
        }

        String acao = req.getParameter("acao");
        String idParam = req.getParameter("produtoId");
        if (idParam == null) {
            idParam = req.getParameter("id");
        }

        if (acao != null && idParam != null) {
            try {
                int produtoId = Integer.parseInt(idParam);
                if ("adicionar".equals(acao)) {
                    boolean encontrado = false;
                    for (ItemCarrinho item : carrinho) {
                        if (item.getProduto().getId() == produtoId) {
                            item.setQuantidade(item.getQuantidade() + 1);
                            encontrado = true;
                            break;
                        }
                    }
                    if (!encontrado) {
                        Produto produto = produtoDAO.buscarPorId(produtoId);
                        if (produto != null) {
                            carrinho.add(new ItemCarrinho(produto, 1));
                        }
                    }
                } else if ("remover".equals(acao)) {
                    carrinho.removeIf(item -> item.getProduto().getId() == produtoId);
                }
            } catch (NumberFormatException | SQLException e) {
                throw new ServletException("Erro ao atualizar carrinho de compras.", e);
            }
            resp.sendRedirect(req.getContextPath() + "/carrinho");
            return;
        }

        double valorTotal = 0.0;
        for (ItemCarrinho item : carrinho) {
            valorTotal += item.getSubtotal();
        }

        req.setAttribute("itens", carrinho);
        req.setAttribute("valorTotal", valorTotal);
        req.getRequestDispatcher("/WEB-INF/views/carrinho.jsp").forward(req, resp);
    }
}
