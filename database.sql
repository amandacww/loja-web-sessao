CREATE TABLE IF NOT EXISTS usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS produto (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    preco NUMERIC(10, 2) NOT NULL,
    icone VARCHAR(20) DEFAULT '📦',
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS pedido (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL REFERENCES usuario(id),
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS pedido_item (
    id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL REFERENCES pedido(id) ON DELETE CASCADE,
    produto_id INT NOT NULL REFERENCES produto(id),
    quantidade INT NOT NULL,
    preco_unitario NUMERIC(10, 2) NOT NULL
);

INSERT INTO usuario (nome, email, senha, ativo) VALUES
('Aluno IFTO', 'aluno@ifto.edu.br', '123456', TRUE),
('Maria Silva', 'maria@ifto.edu.br', '123456', TRUE),
('Usuário Inativo', 'inativo@ifto.edu.br', '123456', FALSE)
ON CONFLICT (email) DO NOTHING;

INSERT INTO produto (nome, descricao, preco, icone, ativo) VALUES
('Notebook Dev Pro', 'Processador octa-core, 16GB RAM e SSD NVMe de 512GB.', 4590.00, '💻', TRUE),
('Teclado Mecânico RGB', 'Switches táteis silenciosos, layout ABNT2 e cabo removível.', 349.90, '⌨️', TRUE),
('Mouse Sem Fio Ergonômico', 'Sensor óptico de alta precisão e bateria recarregável.', 189.50, '🖱️', TRUE),
('Monitor IPS 27" QHD', 'Resolução 2560x1440, 144Hz e ajuste de altura.', 1699.00, '🖥️', TRUE),
('Headset USB com Cancelamento', 'Microfone com redução de ruído para reuniões e aulas.', 279.00, '🎧', TRUE),
('Mochila Impermeável Tech', 'Compartimento acolchoado para portátil até 16 polegadas.', 219.90, '🎒', TRUE);
