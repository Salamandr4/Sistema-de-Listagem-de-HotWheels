-- #################################################################
-- # SCRIPT DML (DATA MANIPULATION LANGUAGE)
-- # UPDATE e DELETE COM CONDIÇÕES
-- # PROJETO: CATALOGAÇÃO DE HOT WHEELS
-- #################################################################

USE hotwheels_db;

-- #################################################################
-- SOLUÇÃO PARA O ERRO 1175 (SAFE UPDATE MODE)
SET SQL_SAFE_UPDATES = 0;
-- #################################################################


-- #################################################################
-- COMANDOS DE UPDATE (3 COMANDOS)
-- #################################################################

-- UPDATE 1: Atualizar o estado de conservação de miniaturas soltas.
UPDATE Miniatura
SET estado_conservacao = 'Solto, Mint Condition'
WHERE estado_conservacao = 'Solto, excelente';

-- UPDATE 2: Reajustar o valor de compras mais antigas de um colecionador específico.
UPDATE Compra
SET valor_total = valor_total * 1.1
WHERE id_colecionador = (SELECT id_colecionador FROM Colecionador WHERE nome = 'Vinicius Silva')
AND data_compra < '2024-03-01';

-- UPDATE 3: Corrigir o nível de raridade de uma categoria.
UPDATE Categoria
SET nome = 'Super Premium'
WHERE nome = 'Premium' AND nivel_raridade = 'Raro';


-- #################################################################
-- COMANDOS DE DELETE (3 COMANDOS)
-- #################################################################

-- DELETE 1: Remover um pacote que saiu de linha.
DELETE FROM Pacote
WHERE nome = 'Mainline Box 2021';


-- DELETE 2: Excluir miniaturas de um fabricante descontinuado (Tomytec).
-- A Miniatura tem dependências em Compra E Pacote_Miniatura.
SET @ID_FABRICANTE_TOMYTEC = (SELECT id_fabricante FROM Fabricante WHERE nome = 'Tomytec');
SET @ID_MINIATURA_AFETADA = (SELECT id_miniatura FROM Miniatura WHERE id_fabricante = @ID_FABRICANTE_TOMYTEC);

-- PASSO 1: Delete a dependência na Compra (id_miniatura é FOREIGN KEY com ON DELETE RESTRICT)
DELETE FROM Compra
WHERE id_miniatura = @ID_MINIATURA_AFETADA;

-- PASSO 2: Delete a dependência na Pacote_Miniatura (id_miniatura é FOREIGN KEY com ON DELETE RESTRICT)
-- ISSO É A CORREÇÃO PARA O ERRO 1451:
DELETE FROM Pacote_Miniatura
WHERE id_miniatura = @ID_MINIATURA_AFETADA;

-- PASSO 3: Agora, finalmente delete a Miniatura (a linha 'pai')
DELETE FROM Miniatura
WHERE id_miniatura = @ID_MINIATURA_AFETADA;


-- DELETE 3: Excluir um colecionador que solicitou a exclusão de sua conta (Juliana Lima).
-- Primeiro, delete a Compra dela para satisfazer a regra RESTRICT:
DELETE FROM Compra
WHERE id_colecionador = (SELECT id_colecionador FROM Colecionador WHERE nome = 'Juliana Lima');

-- Agora, o DELETE do colecionador funcionará.
DELETE FROM Colecionador
WHERE nome = 'Juliana Lima';

-- #################################################################
-- REATIVAÇÃO DO MODO DE SEGURANÇA (Opcional, mas boa prática)
SET SQL_SAFE_UPDATES = 1;
-- FIM DO SCRIPT DML (MANIPULAÇÃO)
-- #################################################################