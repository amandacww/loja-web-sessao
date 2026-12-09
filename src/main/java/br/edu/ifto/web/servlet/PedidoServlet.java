package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.PedidoDAO;
import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Usuario;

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
import java.util.Map;

@WebServlet("/pedidos")
public class PedidoServlet extends HttpServlet {
    private PedidoDAO pedidoDAO;

    @Override
    public void init() {
        this.pedidoDAO = new PedidoDAO();
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuarioLogado") : null;
        Map<Integer, ItemCarrinho> carrinho = (session != null)
                ? (Map<Integer, ItemCarrinho>) session.getAttribute("carrinho")
                : null;

        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (carrinho == null || carrinho.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/carrinho");
            return;
        }

        List<ItemCarrinho> itens = new ArrayList<>(carrinho.values());
        double total = 0.0;
        for (ItemCarrinho item : itens) {
            total += item.getSubtotal();
        }

        try {
            int pedidoId = pedidoDAO.registrarPedido(usuario, itens, total);
            session.removeAttribute("carrinho");

            req.setAttribute("pedidoId", pedidoId);
            req.setAttribute("itens", itens);
            req.setAttribute("valorTotal", total);
            req.getRequestDispatcher("/WEB-INF/views/pedido-confirmado.jsp").forward(req, resp);
        } catch (SQLException e) {
            req.setAttribute("erro", "Não foi possível concluir o pedido. Nenhuma alteração foi salva: " + e.getMessage());
            req.setAttribute("itens", itens);
            req.setAttribute("valorTotal", total);
            req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
        }
    }
}
