-- #################################################################
-- # SCRIPT DDL (DATA DEFINITION LANGUAGE)
-- # CRIAÇÃO DO BANCO DE DADOS E TABELAS
-- # PROJETO: CATALOGAÇÃO DE HOT WHEELS
-- #################################################################

-- EXTRA Comando de Limpeza (Opcional, mas Altamente Recomendado)
-- Apaga o banco de dados (se ele existir) para garantir que estamos começando do zero.
DROP DATABASE IF EXISTS hotwheels_db;

-- 1. Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS hotwheels_db;
USE hotwheels_db;

-- 2. Criação das Tabelas
-- Tabela 1: Colecionador (Entidade Forte)
CREATE TABLE Colecionador (
    id_colecionador INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);

-- Tabela 2: Fabricante (Entidade Forte Descritiva)
CREATE TABLE Fabricante (
    id_fabricante INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    pais_origem VARCHAR(50)
);

-- Tabela 3: Categoria (Entidade Forte Descritiva - Ex: Mainline, T-Hunt)
CREATE TABLE Categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    nivel_raridade VARCHAR(20)
);

-- Tabela 4: Pacote (Entidade Forte)
CREATE TABLE Pacote (
    id_pacote INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    tipo VARCHAR(50),
    ano YEAR
);

-- Tabela 5: Miniatura (Entidade Principal do Sistema)
CREATE TABLE Miniatura (
    id_miniatura INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    ano INT NOT NULL,
    escala VARCHAR(10),
    estado_conservacao VARCHAR(50),
    
    -- Chaves Estrangeiras
    id_fabricante INT NOT NULL,
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_fabricante) REFERENCES Fabricante(id_fabricante)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Tabela 6: Compra (Registra a transação de aquisição do Colecionador)
CREATE TABLE Compra (
    id_compra INT PRIMARY KEY AUTO_INCREMENT,
    data_compra DATE NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    local_compra VARCHAR(100),

    -- Chaves Estrangeiras
    id_colecionador INT NOT NULL,
    id_miniatura INT NOT NULL, -- Ligação 1:N com Miniatura (uma compra registra um item)
    
    FOREIGN KEY (id_colecionador) REFERENCES Colecionador(id_colecionador)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_miniatura) REFERENCES Miniatura(id_miniatura)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Tabela 7: Pacote_Miniatura (Tabela Associativa N:N - Resolvendo Miniatura em Pacote)
CREATE TABLE Pacote_Miniatura (
    id_pacote INT NOT NULL,
    id_miniatura INT NOT NULL,
    
    PRIMARY KEY (id_pacote, id_miniatura),
    
    FOREIGN KEY (id_pacote) REFERENCES Pacote(id_pacote)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_miniatura) REFERENCES Miniatura(id_miniatura)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- #################################################################
-- FIM DO SCRIPT DDL
-- #################################################################