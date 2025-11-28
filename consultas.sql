-- #################################################################
-- # SCRIPT DQL (DATA QUERY LANGUAGE)
-- # CONSULTAS COMPLEXAS PARA ANÁLISE DE DADOS
-- # PROJETO: CATALOGAÇÃO DE HOT WHEELS
-- #################################################################

USE hotwheels_db;

-- Consulta 1: Simples com WHERE
-- Objetivo: Ver todas as miniaturas que estão na categoria 'Premium'
-- e que foram fabricadas no ano de 2023 ou depois.
SELECT M.nome, M.ano, C.nome AS Categoria
FROM Miniatura M
JOIN Categoria C ON M.id_categoria = C.id_categoria
WHERE C.nome = 'Premium' AND M.ano >= 2023;

-- Consulta 2: Média com GROUP BY
-- Objetivo: Ver o valor médio gasto por compra, por colecionador,
-- e o número total de itens que cada um possui no sistema (via Compra).
SELECT 
    C.nome AS Colecionador,
    COUNT(CP.id_compra) AS Total_Itens_Adquiridos,
    AVG(CP.valor_total) AS Media_Gasto_Por_Item
FROM Colecionador C
JOIN Compra CP ON C.id_colecionador = CP.id_colecionador
GROUP BY C.nome
ORDER BY Media_Gasto_Por_Item DESC;

-- Consulta 3: JOIN Múltiplo (4 Tabelas)
-- Objetivo: Listar todos os itens que fazem parte do pacote '5-Pack JDM',
-- mostrando o nome da miniatura, o fabricante e a categoria.
SELECT 
    P.nome AS Nome_Pacote,
    M.nome AS Nome_Miniatura,
    F.nome AS Fabricante,
    CAT.nome AS Categoria
FROM Pacote P
JOIN Pacote_Miniatura PM ON P.id_pacote = PM.id_pacote
JOIN Miniatura M ON PM.id_miniatura = M.id_miniatura
JOIN Fabricante F ON M.id_fabricante = F.id_fabricante
JOIN Categoria CAT ON M.id_categoria = CAT.id_categoria
WHERE P.nome = '5-Pack JDM';

-- Consulta 4: JOIN com COUNT e ORDER BY
-- Objetivo: Listar quais fabricantes possuem o maior número de miniaturas no catálogo.
SELECT 
    F.nome AS Fabricante,
    COUNT(M.id_miniatura) AS Total_Miniaturas
FROM Fabricante F
JOIN Miniatura M ON F.id_fabricante = M.id_fabricante
GROUP BY F.nome
ORDER BY Total_Miniaturas DESC;

-- Consulta 5: Consulta de Raridade (Filtrando Super T-Hunts)
-- Objetivo: Encontrar todos os colecionadores que compraram miniaturas 'Raríssimas' (Super T-Hunt).
SELECT DISTINCT
    C.nome AS Colecionador,
    M.nome AS Miniatura_Rara,
    CATE.nome AS Nivel_Raridade
FROM Colecionador C
JOIN Compra CP ON C.id_colecionador = CP.id_colecionador
JOIN Miniatura M ON CP.id_miniatura = M.id_miniatura
JOIN Categoria CATE ON M.id_categoria = CATE.id_categoria
WHERE CATE.nivel_raridade = 'Raríssimo';