package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.ProdutoMongoRepository;
import br.edu.ifto.web.model.Produto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/produtos")
public class ProdutoServlet extends HttpServlet {
    private ProdutoMongoRepository repository;

    @Override
    public void init() {
        this.repository = new ProdutoMongoRepository();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Produto> produtos = repository.listarTodos();
        req.setAttribute("produtos", produtos);
        req.getRequestDispatcher("/WEB-INF/views/produtos.jsp").forward(req, resp);
    }
}