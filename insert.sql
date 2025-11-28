-- #################################################################
-- # SCRIPT DML (DATA MANIPULATION LANGUAGE)
-- # INSERÇÃO DE DADOS INICIAIS (POVOAMENTO)
-- # PROJETO: CATALOGAÇÃO DE HOT WHEELS
-- #################################################################

USE hotwheels_db;

-- 1. Inserção na Tabela Fabricante
INSERT INTO Fabricante (nome, pais_origem) VALUES
('Mattel', 'Estados Unidos'),
('Greenlight', 'Estados Unidos'),
('Tomytec', 'Japão');

-- 2. Inserção na Tabela Categoria
INSERT INTO Categoria (nome, nivel_raridade) VALUES
('Mainline', 'Comum'),
('Super T-Hunt', 'Raríssimo'),
('Premium', 'Raro'),
('Boulevard', 'Raro');

-- 3. Inserção na Tabela Colecionador
INSERT INTO Colecionador (nome, email, telefone) VALUES
('Vinicius Silva', 'vinicius.s@email.com', '11987654321'),
('Carlos Andrade', 'carlos.a@email.com', '21998765432'),
('Juliana Lima', 'juliana.l@email.com', '31988776655');

-- 4. Inserção na Tabela Miniatura (Depende de Fabricante e Categoria)
-- MINIATURA 1 (Miniatura Comum, Fabricante Mattel)
INSERT INTO Miniatura (nome, ano, escala, estado_conservacao, id_fabricante, id_categoria) VALUES
('Nissan Skyline GT-R R34', 2022, '1:64', 'Novo na embalagem', 1, 1),
-- MINIATURA 2 (Miniatura T-Hunt, Fabricante Mattel)
('Volkswagen Kombi Pickup', 2020, '1:64', 'Novo na embalagem', 1, 2),
-- MINIATURA 3 (Miniatura Premium, Fabricante Greenlight)
('Camaro SS 1969', 2023, '1:64', 'Solto, excelente', 2, 3),
-- MINIATURA 4 (Miniatura Comum, Fabricante Mattel)
('Dodge Charger Daytona', 2021, '1:64', 'Novo na embalagem', 1, 1),
-- MINIATURA 5 (Miniatura Premium, Fabricante Tomytec)
('Toyota Supra A80', 2024, '1:64', 'Novo na embalagem', 3, 3);

-- 5. Inserção na Tabela Pacote
INSERT INTO Pacote (nome, tipo, ano) VALUES
('5-Pack JDM', 'Multi-Pack', 2022),
('Boulevard Series 2023', 'Premium', 2023),
('Mainline Box 2021', 'Standard', 2021);

-- 6. Inserção na Tabela Compra (Registra a aquisição de uma Miniatura)
-- Compra 1: Vinicius compra a R34 (Miniatura 1)
INSERT INTO Compra (data_compra, valor_total, local_compra, id_colecionador, id_miniatura) VALUES
('2024-01-12', 79.90, 'Loja Online X', 1, 1),
-- Compra 2: Carlos compra a Kombi (Miniatura 2)
('2024-02-03', 39.90, 'Feira de Colecionadores', 2, 2),
-- Compra 3: Juliana compra o Camaro (Miniatura 3)
('2024-03-20', 119.90, 'Hobby Store', 3, 3),
-- Compra 4: Vinicius compra o Dodge (Miniatura 4)
('2024-04-05', 85.00, 'Loja Online X', 1, 4),
-- Compra 5: Carlos compra o Supra (Miniatura 5)
('2024-05-10', 150.00, 'Hobby Store', 2, 5);

-- 7. Inserção na Tabela Pacote_Miniatura (Associação N:N)
INSERT INTO Pacote_Miniatura (id_pacote, id_miniatura) VALUES
-- Pacote 1 (5-Pack JDM) contém 3 miniaturas
(1, 1), -- R34
(1, 4), -- Dodge
(1, 5), -- Supra
-- Pacote 2 (Boulevard Series 2023) contém 2 miniaturas (Camaro e Kombi)
(2, 2), -- Kombi
(2, 3); -- Camaro

-- #################################################################
-- FIM DO SCRIPT DML (INSERT)
-- #################################################################