/*
====================================================
Projeto: Pet Food Control System
Banco: SQL Server
Autor(a): Daiana Gilli
====================================================
*/

----------------------------------------------------
-- 1) CRIAR O BANCO
----------------------------------------------------
CREATE DATABASE ControleDeRacaoDB;

USE ControleDeRacaoDB;

----------------------------------------------------
-- 2) LIMPAR TABELAS (APENAS EM AMBIENTE DE TESTE)
----------------------------------------------------
IF OBJECT_ID('dbo.Racoes', 'U') IS NOT NULL
    DROP TABLE dbo.Racoes;

IF OBJECT_ID('dbo.Agenda', 'U') IS NOT NULL
    DROP TABLE dbo.Agenda;

IF OBJECT_ID('dbo.Pets', 'U') IS NOT NULL
    DROP TABLE dbo.Pets;

----------------------------------------------------
-- 3) CRIAR TABELA PETS
----------------------------------------------------
CREATE TABLE Pets (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Idade INT NOT NULL,
    Peso FLOAT NOT NULL,                
    MarcaRacao VARCHAR(100) NULL,
    CodigoAcesso VARCHAR(6) NULL,
    DataCriacao DATETIME2 NOT NULL
);

----------------------------------------------------
-- 4) CRIAR TABELA RACOES
----------------------------------------------------
CREATE TABLE Racoes (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    PetId INT NOT NULL,
    ConsumoDiarioKg DECIMAL(8,2) NOT NULL,
    EstoqueAtualKg DECIMAL(8,2) NOT NULL,
    UltimaCompraKg DECIMAL(8,2) NOT NULL,
    DataAtualizacao DATETIME2 NOT NULL,

    CONSTRAINT FK_Racoes_Pets FOREIGN KEY (PetId)
        REFERENCES Pets(Id)
        ON DELETE CASCADE
);

----------------------------------------------------
-- 5) CRIAR TABELA AGENDA
----------------------------------------------------
CREATE TABLE Agenda (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    HorarioMatutino VARCHAR(20),
    HorarioVespertino VARCHAR(20),
    HorarioNoturno VARCHAR(20)
);

----------------------------------------------------
-- 6) INSERIR EXEMPLOS
----------------------------------------------------
-- PET EXEMPLO (simples)
INSERT INTO Pets (Nome, Idade, Peso, MarcaRacao, CodigoAcesso, DataCriacao)
VALUES ('Thor', 5, 24.5, 'Golden Special', NEWID(), GETDATE());

-- RACOES EXEMPLO
INSERT INTO Racoes (PetId, ConsumoDiarioKg, EstoqueAtualKg, UltimaCompraKg, DataAtualizacao)
VALUES (1, 0.80, 12.00, 20.00, GETDATE());

-- AGENDA EXEMPLO
INSERT INTO Agenda (HorarioMatutino, HorarioVespertino, HorarioNoturno)
VALUES ('08:00', '13:00', '20:00');
