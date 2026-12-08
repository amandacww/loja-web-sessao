package br.edu.ifto.web.listener;

import br.edu.ifto.web.dao.ConnectionFactory;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        String inicio = LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
        context.setAttribute("inicioAplicacao", inicio);

        try (Connection conn = ConnectionFactory.getConnection()) {
            System.out.println("[Loja Web] Conexão com PostgreSQL validada com sucesso em: " + inicio);
        } catch (SQLException e) {
            System.err.println("[Loja Web] Erro ao conectar ao PostgreSQL na inicialização: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
