package br.edu.ifto.web.listener;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;
import java.util.concurrent.atomic.AtomicInteger;

public class SessionCounterListener implements HttpSessionListener {
    private final AtomicInteger contador = new AtomicInteger(0);

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        int ativas = contador.incrementAndGet();
        atualizarContexto(se.getSession().getServletContext(), ativas);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        int ativas = contador.updateAndGet(atual -> Math.max(0, atual - 1));
        atualizarContexto(se.getSession().getServletContext(), ativas);
    }

    private void atualizarContexto(ServletContext context, int ativas) {
        if (context != null) {
            context.setAttribute("sessoesAtivas", ativas);
        }
    }
}
