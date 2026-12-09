# 🛍️ Loja Web - Web1 - Controle de Sessão, Filtros, Listeners e Persistência em PostgreSQL

Aplicação Java Web desenvolvida para a disciplina de Desenvolvimento Web (IFTO), evoluindo o catálogo e carrinho em memória (`HttpSession`) para uma arquitetura completa com autenticação, controle de acesso por `Filter`, monitoramento por `Listener` e persistência transacional em **PostgreSQL** via **JDBC**.

---

## 🛠️ Stack Tecnológica

* **Linguagem:** Java 21
* **Build e Gerenciamento de Dependências:** Apache Maven
* **Servidor Web / Servlet Container:** Apache Tomcat 9 (via Cargo Maven3 Plugin)
* **Especificação Web:** Java Servlet 4.0, JSP e JSTL 1.2
* **Banco de Dados:** PostgreSQL (Driver JDBC `org.postgresql:postgresql`)
* **Ambiente em Nuvem:** GitHub Codespaces (`.devcontainer` configurado com Java 21, Maven e PostgreSQL)

---

## 🧱 Arquitetura e Organização do Projeto

```text
loja-web-sessao/
├── .devcontainer/
│   └── devcontainer.json          # Provisionamento automático (Java 21 + Maven + PostgreSQL)
├── database.sql                   # Script DDL/DML (tabelas e dados iniciais)
├── pom.xml                        # Dependências e configuração do Tomcat 9 (Cargo)
└── src/main/
    ├── java/br/edu/ifto/web/
    │   ├── dao/                   # ConnectionFactory, UsuarioDAO, ProdutoDAO, PedidoDAO
    │   ├── filter/                # EncodingFilter (UTF-8) e AutenticacaoFilter
    │   ├── listener/              # AppContextListener e SessionCounterListener
    │   ├── model/                 # Usuario, Produto, ItemCarrinho
    │   └── servlet/               # Login, Logout, Produto, Carrinho, CarrinhoItem, Checkout, Pedido
    └── webapp/
        ├── index.jsp              # Página inicial pública com dados do ServletContext
        ├── assets/css/style.css   # Estilização da interface
        └── WEB-INF/
            ├── web.xml            # Ordem dos Filters e registro dos Listeners
            └── views/             # login.jsp, produtos.jsp, carrinho.jsp, checkout.jsp, pedido-confirmado.jsp
