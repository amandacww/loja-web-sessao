package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.ProdutoDAO;
import br.edu.ifto.web.model.Produto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/produtos")
public class ProdutoServlet extends HttpServlet {
    private ProdutoDAO produtoDAO;

    @Override
    public void init() {
        this.produtoDAO = new ProdutoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Produto> produtos = produtoDAO.listarTodos();
            req.setAttribute("produtos", produtos);
            req.getRequestDispatcher("/WEB-INF/views/produtos.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Erro ao listar produtos do PostgreSQL.", e);
        }
    }
}
