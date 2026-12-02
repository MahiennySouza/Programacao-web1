CREATE TABLE IF NOT EXISTS produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0));


INSERT INTO produtos (nome, descricao, preco)
VALUES
 ('Notebook', 'Eletrônico', 3500.00),
 ('Mouse', 'Eletrônico', 80.00),
 ('Teclado Mecânico', 'Eletrônico', 250.00),
 ('Monitor', 'Eletrônico', 1200.00),
 ('Headset', 'Eletrônico', 180.00);