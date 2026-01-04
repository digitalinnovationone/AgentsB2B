

CREATE TABLE produto (
    id_produto       SERIAL PRIMARY KEY,          -- identificador único
    nome             VARCHAR(100) NOT NULL,       -- nome do produto
    categoria        VARCHAR(50),                 -- categoria (ex: Bebida, Eletrônico)
    preco            DECIMAL(10,2) NOT NULL,      -- preço atual
    status_ativo     BOOLEAN NOT NULL DEFAULT TRUE, -- se o produto ainda está ativo
    total_stock      INT NOT NULL DEFAULT 0,        -- quantidade em estoque
    criado_em        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE venda (
    id_venda         SERIAL PRIMARY KEY,          
    id_produto       INT NOT NULL,                -- FK p/ produto
    data_venda       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantidade       INT NOT NULL DEFAULT 1,      -- qtd vendida
    valor_unitario   DECIMAL(10,2) NOT NULL,      -- preço do produto no momento da venda
    canal_venda      VARCHAR(50),                 -- ex: "Loja Física", "E-commerce", "Marketplace"
    cliente_id       VARCHAR(50),                 -- opcional: id do cliente em outro sistema
    CONSTRAINT fk_venda_produto
        FOREIGN KEY (id_produto) REFERENCES produto (id_produto)
);

CREATE TABLE feedback_venda (
    id_feedback   SERIAL PRIMARY KEY,                
    id_cliente    VARCHAR(10),
    rating        INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),  -- avaliação de 1 a 5
    comentario    TEXT,                              
    criado_em     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE feedback_venda ADD COLUMN id_venda INT;

INSERT INTO produto (nome, categoria, preco, status_ativo, total_stock) VALUES
-- Bebidas
('Café Especial 250g', 'Bebida', 29.90, TRUE, 120),
('Cerveja Artesanal IPA 500ml', 'Bebida', 18.50, TRUE, 200),
('Chá Verde Orgânico 200g', 'Bebida', 22.00, TRUE, 80),
('Suco Natural de Laranja 1L', 'Bebida', 9.90, TRUE, 150),
('Barra de Proteína 60g', 'Alimento', 8.50, TRUE, 300),
('Pasta de Amendoim Integral 500g', 'Alimento', 19.90, TRUE, 110),
('Granola Artesanal 1kg', 'Alimento', 27.90, TRUE, 90),
('Mix de Castanhas 200g', 'Alimento', 15.00, TRUE, 250),
('Notebook Gamer XYZ 16GB RAM', 'Eletrônico', 4500.00, TRUE, 30),
('Smartphone ABC Tela 6.5"', 'Eletrônico', 3200.00, TRUE, 50),
('Fone de Ouvido Bluetooth', 'Eletrônico', 250.00, TRUE, 100),
('Smartwatch Fitness Tracker', 'Eletrônico', 800.00, TRUE, 70);
SELECT * FROM produto

 SELECT nome, categoria, preco, status_ativo, total_stock 
              FROM produto where status_ativo = 'True'

              SELECT * FROM venda