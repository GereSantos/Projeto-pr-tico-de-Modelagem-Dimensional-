
-- ==========================================
-- PROJETO: STAR SCHEMA SALES
-- CONSULTAS ANALÍTICAS
-- ==========================================

USE star_schema_sales;


-- 01. FATURAMENTO TOTAL
SELECT
    SUM(Valor_Total) AS Faturamento_Total
FROM Fato_Vendas;



-- 02. FATURAMENTO POR PRODUTO
SELECT
    p.Nome_Produto,
    SUM(v.Valor_Total) AS Faturamento_Total
FROM Fato_Vendas v
INNER JOIN Dim_Produto p
    ON v.ID_Produto = p.ID_Produto
GROUP BY p.Nome_Produto
ORDER BY Faturamento_Total DESC;



-- 03. FATURAMENTO POR CLIENTE
SELECT
    c.Nome AS Nome_Cliente,
    SUM(v.Valor_Total) AS Faturamento_Total
FROM Fato_Vendas v
INNER JOIN Dim_Cliente c
    ON v.ID_Cliente = c.ID_Cliente
GROUP BY c.Nome
ORDER BY Faturamento_Total DESC;


-- 04. VENDAS POR MÊS
SELECT
    d.Nome_Mes,
    SUM(v.Valor_Total) AS Faturamento_Mensal
FROM Fato_Vendas v
INNER JOIN Dim_Data d
    ON v.ID_Data = d.ID_Data
GROUP BY d.Mes, d.Nome_Mes
ORDER BY d.Mes;

-- 05. VENDAS POR LOJA
SELECT
    l.Nome_Loja,
    SUM(v.Valor_Total) AS Faturamento_Total
FROM Fato_Vendas v
INNER JOIN Dim_Loja l
    ON v.ID_Loja = l.ID_Loja
GROUP BY l.Nome_Loja
ORDER BY Faturamento_Total DESC;