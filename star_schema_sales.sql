
-- ==========================================
-- PROJETO: STAR SCHEMA SALES
-- Banco de dados: MySQL
-- ==========================================


-- 01. CRIAÇÃO DO BANCO

CREATE DATABASE IF NOT EXISTS star_schema_sales;

USE star_schema_sales;


-- 02. CRIAÇÃO DAS TABELAS

-- Clientes
CREATE TABLE Dim_Cliente (
    ID_Cliente INT PRIMARY KEY AUTO_INCREMENT,
    Codigo_Cliente VARCHAR(20) NOT NULL,
    Nome VARCHAR(100),
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    Categoria VARCHAR(50),
    Data_Inicio DATE,
    Data_Fim DATE,
    Registro_Atual BOOLEAN
);

-- Produtos
CREATE TABLE Dim_Produto (
    ID_Produto INT PRIMARY KEY AUTO_INCREMENT,
    Nome_Produto VARCHAR(100),
    Categoria VARCHAR(50),
    Marca VARCHAR(50),
    Preco_Atual DECIMAL(10,2)
);

-- Datas
CREATE TABLE Dim_Data (
    ID_Data INT PRIMARY KEY,
    Data DATE,
    Dia INT,
    Mes INT,
    Nome_Mes VARCHAR(20),
    Trimestre INT,
    Ano INT
);

-- Lojas
CREATE TABLE Dim_Loja (
    ID_Loja INT PRIMARY KEY AUTO_INCREMENT,
    Nome_Loja VARCHAR(100),
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    Regiao VARCHAR(50)
);

-- Vendas
CREATE TABLE Fato_Vendas (
    ID_Venda INT PRIMARY KEY AUTO_INCREMENT,
    ID_Pedido INT,
    ID_Cliente INT,
    ID_Produto INT,
    ID_Data INT,
    ID_Loja INT,
    Quantidade INT,
    Valor_Unitario DECIMAL(10,2),
    Valor_Total DECIMAL(10,2),

    FOREIGN KEY (ID_Cliente) REFERENCES Dim_Cliente(ID_Cliente),
    FOREIGN KEY (ID_Produto) REFERENCES Dim_Produto(ID_Produto),
    FOREIGN KEY (ID_Data) REFERENCES Dim_Data(ID_Data),
    FOREIGN KEY (ID_Loja) REFERENCES Dim_Loja(ID_Loja)
);


-- 03. INSERÇÃO DOS DADOS

-- Clientes
INSERT INTO Dim_Cliente
(Codigo_Cliente, Nome, Cidade, Estado, Categoria,
 Data_Inicio, Data_Fim, Registro_Atual)
VALUES
('CLI001', 'João Silva', 'Campinas', 'SP', 'Premium', '2025-01-01', NULL, TRUE),
('CLI002', 'Maria Santos', 'São Paulo', 'SP', 'Regular', '2025-01-01', NULL, TRUE),
('CLI003', 'Pedro Oliveira', 'Santos', 'SP', 'Premium', '2025-01-01', NULL, TRUE);

-- Produtos
INSERT INTO Dim_Produto
(Nome_Produto, Categoria, Marca, Preco_Atual)
VALUES
('Notebook', 'Eletrônicos', 'Dell', 3500.00),
('Smartphone', 'Eletrônicos', 'Samsung', 2200.00),
('Cadeira', 'Móveis', 'Flexform', 850.00),
('Monitor', 'Eletrônicos', 'LG', 1100.00);

-- Datas
INSERT INTO Dim_Data
(ID_Data, Data, Dia, Mes, Nome_Mes, Trimestre, Ano)
VALUES
(20260105, '2026-01-05', 5, 1, 'Janeiro', 1, 2026),
(20260210, '2026-02-10', 10, 2, 'Fevereiro', 1, 2026),
(20260315, '2026-03-15', 15, 3, 'Março', 1, 2026),
(20260420, '2026-04-20', 20, 4, 'Abril', 2, 2026),
(20260525, '2026-05-25', 25, 5, 'Maio', 2, 2026);

-- Lojas
INSERT INTO Dim_Loja
(Nome_Loja, Cidade, Estado, Regiao)
VALUES
('Loja Campinas', 'Campinas', 'SP', 'Sudeste'),
('Loja Santos', 'Santos', 'SP', 'Sudeste');

-- Vendas
INSERT INTO Fato_Vendas
(ID_Pedido, ID_Cliente, ID_Produto, ID_Data, ID_Loja,
 Quantidade, Valor_Unitario, Valor_Total)
VALUES
(1001, 1, 1, 20260105, 1, 1, 3500.00, 3500.00),
(1001, 1, 4, 20260105, 1, 1, 1100.00, 1100.00),
(1002, 2, 2, 20260210, 2, 2, 2200.00, 4400.00),
(1003, 3, 3, 20260315, 1, 1, 850.00, 850.00),
(1003, 3, 4, 20260315, 1, 2, 1100.00, 2200.00);


-- 04. SCD TIPO 2

-- Encerra a versão anterior do cliente
UPDATE Dim_Cliente
SET
    Data_Fim = '2026-01-31',
    Registro_Atual = FALSE
WHERE Codigo_Cliente = 'CLI001'
  AND Registro_Atual = TRUE;

-- Insere a nova versão com a cidade atualizada
INSERT INTO Dim_Cliente
(Codigo_Cliente, Nome, Cidade, Estado, Categoria,
 Data_Inicio, Data_Fim, Registro_Atual)
VALUES
('CLI001', 'João Silva', 'São Paulo', 'SP', 'Premium',
 '2026-02-01', NULL, TRUE);


-- 05. VALIDAÇÃO DO MODELO

-- Consulta geral das vendas
SELECT
    v.ID_Pedido,
    c.Nome AS Nome_Cliente,
    p.Nome_Produto,
    d.Data AS Data_Venda,
    l.Nome_Loja,
    v.Quantidade,
    v.Valor_Unitario,
    v.Valor_Total
FROM Fato_Vendas v
INNER JOIN Dim_Cliente c
    ON v.ID_Cliente = c.ID_Cliente
INNER JOIN Dim_Produto p
    ON v.ID_Produto = p.ID_Produto
INNER JOIN Dim_Data d
    ON v.ID_Data = d.ID_Data
INNER JOIN Dim_Loja l
    ON v.ID_Loja = l.ID_Loja;


-- Conferência do histórico de clientes
SELECT
    Codigo_Cliente,
    ID_Cliente,
    Nome,
    Cidade,
    Data_Inicio,
    Data_Fim,
    Registro_Atual
FROM Dim_Cliente
WHERE Codigo_Cliente = 'CLI001'
ORDER BY Data_Inicio;
