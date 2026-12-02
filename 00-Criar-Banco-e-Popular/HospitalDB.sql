/*
PROJETO: HospitalDB
OBJETIVO: Criar um banco de dados fictício para praticar consultas SQL Server.
DADOS GERADOS:
- 500 pacientes
- 100 funcionários
- 8 setores
- 300 internações

INSTRUÇÕES:
1. Execute este arquivo no SQL Server Management Studio (SSMS).
2. O script cria o banco HospitalDB. Se ele já existir, o script interrompe
   para evitar apagar ou sobrescrever seus dados.
3. Para recriar do zero, exclua o banco manualmente no SSMS e execute novamente.
*/

IF DB_ID(N'HospitalDB') IS NOT NULL
BEGIN
    THROW 50001, 'O banco HospitalDB já existe. Para evitar perda de dados, o script foi interrompido. Exclua ou renomeie o banco antes de executar novamente.', 1;
END;
GO

CREATE DATABASE HospitalDB;
GO

USE HospitalDB;
GO

/* =========================
   1. CRIAÇÃO DAS TABELAS
   ========================= */

CREATE TABLE dbo.Setores
(
    IdSetor INT IDENTITY(1,1) CONSTRAINT PK_Setores PRIMARY KEY,
    NomeSetor VARCHAR(80) NOT NULL,
    Responsavel VARCHAR(100) NULL,
    Ramal VARCHAR(10) NULL
);
GO

CREATE TABLE dbo.Pacientes
(
    IdPaciente INT IDENTITY(1,1) CONSTRAINT PK_Pacientes PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Sobrenome VARCHAR(100) NOT NULL,
    Sexo CHAR(1) NOT NULL,
    DataNascimento DATE NOT NULL,
    Cidade VARCHAR(80) NOT NULL,
    Telefone VARCHAR(20) NULL,
    CONSTRAINT CK_Pacientes_Sexo CHECK (Sexo IN ('F', 'M', 'O'))
);
GO

CREATE TABLE dbo.Funcionarios
(
    IdFuncionario INT IDENTITY(1,1) CONSTRAINT PK_Funcionarios PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Sobrenome VARCHAR(100) NOT NULL,
    Cargo VARCHAR(80) NOT NULL,
    Setor VARCHAR(80) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    DataAdmissao DATE NOT NULL
);
GO

CREATE TABLE dbo.Internacoes
(
    IdInternacao INT IDENTITY(1,1) CONSTRAINT PK_Internacoes PRIMARY KEY,
    IdPaciente INT NOT NULL,
    DataEntrada DATE NOT NULL,
    DataSaida DATE NULL,
    TipoInternacao VARCHAR(50) NOT NULL,
    Leito VARCHAR(10) NOT NULL,
    CONSTRAINT FK_Internacoes_Pacientes
        FOREIGN KEY (IdPaciente) REFERENCES dbo.Pacientes(IdPaciente),
    CONSTRAINT CK_Internacoes_Datas
        CHECK (DataSaida IS NULL OR DataSaida >= DataEntrada)
);
GO

/* =========================
   2. INSERT DOS SETORES
   ========================= */

INSERT INTO dbo.Setores (NomeSetor, Responsavel, Ramal)
VALUES
('UTI', 'Mariana Costa', '2101'),
('Emergência', 'Roberto Lima', '2102'),
('Hemíodialise', 'Patricia Souza', '2103'),
('Administrativo', 'Carlos Mendes', '2104'),
('Recepção', 'Fernanda Alves', '2105'),
('Oncologia', 'Ricardo Santos', '2106'),
('Centro Cirúrgico', 'Juliana Martins', '2107'),
('Enfermaria', NULL, NULL);
GO

/* =========================
   3. INSERT DE 500 PACIENTES
   ========================= */

;WITH Numeros AS
(
    SELECT TOP (500)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects AS a
    CROSS JOIN sys.all_objects AS b
),
Nomes AS
(
    SELECT
        n,
        CASE (n % 20)
            WHEN 0 THEN 'Ana' WHEN 1 THEN 'João' WHEN 2 THEN 'Maria'
            WHEN 3 THEN 'Pedro' WHEN 4 THEN 'Lucas' WHEN 5 THEN 'Mariana'
            WHEN 6 THEN 'Gabriel' WHEN 7 THEN 'Juliana' WHEN 8 THEN 'Rafael'
            WHEN 9 THEN 'Beatriz' WHEN 10 THEN 'Carlos' WHEN 11 THEN 'Camila'
            WHEN 12 THEN 'Felipe' WHEN 13 THEN 'Patrícia' WHEN 14 THEN 'Bruno'
            WHEN 15 THEN 'Larissa' WHEN 16 THEN 'Eduardo' WHEN 17 THEN 'Isabela'
            WHEN 18 THEN 'Ricardo' ELSE 'Aline'
        END AS Nome,
        CASE (n % 20)
            WHEN 0 THEN 'Silva' WHEN 1 THEN 'Souza' WHEN 2 THEN 'Oliveira'
            WHEN 3 THEN 'Santos' WHEN 4 THEN 'Pereira' WHEN 5 THEN 'Costa'
            WHEN 6 THEN 'Rodrigues' WHEN 7 THEN 'Almeida' WHEN 8 THEN 'Nascimento'
            WHEN 9 THEN 'Lima' WHEN 10 THEN 'Gomes' WHEN 11 THEN 'Ribeiro'
            WHEN 12 THEN 'Carvalho' WHEN 13 THEN 'Martins' WHEN 14 THEN 'Araújo'
            WHEN 15 THEN 'Mendes' WHEN 16 THEN 'Barbosa' WHEN 17 THEN 'Fernandes'
            WHEN 18 THEN 'Cardoso' ELSE 'Moreira'
        END AS Sobrenome
    FROM Numeros
)
INSERT INTO dbo.Pacientes
    (Nome, Sobrenome, Sexo, DataNascimento, Cidade, Telefone)
SELECT
    Nome,
    Sobrenome,
    CASE WHEN n % 2 = 0 THEN 'F' ELSE 'M' END,
    DATEADD(DAY, -((n * 37) % 25000), CONVERT(DATE, '2026-01-01')),
    CASE (n % 8)
        WHEN 0 THEN 'São Paulo'
        WHEN 1 THEN 'Poá'
        WHEN 2 THEN 'Suzano'
        WHEN 3 THEN 'Ribeirão Pires'
        WHEN 4 THEN 'Mogi das Cruzes'
        WHEN 5 THEN 'Itaquaquecetuba'
        WHEN 6 THEN 'Guarulhos'
        ELSE 'Santo André'
    END,
    CASE WHEN n % 7 = 0 THEN NULL
         ELSE CONCAT('(11) 9', RIGHT('00000000' + CAST(10000000 + n AS VARCHAR(8)), 8))
    END
FROM Nomes;
GO

/* =========================
   4. INSERT DE 100 FUNCIONÁRIOS
   ========================= */

;WITH Numeros AS
(
    SELECT TOP (100)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
),
Nomes AS
(
    SELECT
        n,
        CASE (n % 15)
            WHEN 0 THEN 'Marcos' WHEN 1 THEN 'Paula' WHEN 2 THEN 'André'
            WHEN 3 THEN 'Renata' WHEN 4 THEN 'Daniel' WHEN 5 THEN 'Priscila'
            WHEN 6 THEN 'Rodrigo' WHEN 7 THEN 'Vanessa' WHEN 8 THEN 'Thiago'
            WHEN 9 THEN 'Camila' WHEN 10 THEN 'Marcelo' WHEN 11 THEN 'Débora'
            WHEN 12 THEN 'Fábio' WHEN 13 THEN 'Simone' ELSE 'Leandro'
        END AS Nome,
        CASE (n % 15)
            WHEN 0 THEN 'Ferreira' WHEN 1 THEN 'Moura' WHEN 2 THEN 'Barros'
            WHEN 3 THEN 'Teixeira' WHEN 4 THEN 'Dias' WHEN 5 THEN 'Correia'
            WHEN 6 THEN 'Freitas' WHEN 7 THEN 'Pinto' WHEN 8 THEN 'Machado'
            WHEN 9 THEN 'Azevedo' WHEN 10 THEN 'Cunha' WHEN 11 THEN 'Castro'
            WHEN 12 THEN 'Ramos' WHEN 13 THEN 'Vieira' ELSE 'Monteiro'
        END AS Sobrenome
    FROM Numeros
)
INSERT INTO dbo.Funcionarios
    (Nome, Sobrenome, Cargo, Setor, Salario, DataAdmissao)
SELECT
    Nome,
    Sobrenome,
    CASE (n % 8)
        WHEN 0 THEN 'Técnico de Enfermagem'
        WHEN 1 THEN 'Enfermeiro'
        WHEN 2 THEN 'Médico'
        WHEN 3 THEN 'Técnico de Hemodiálise'
        WHEN 4 THEN 'Recepcionista'
        WHEN 5 THEN 'Analista Administrativo'
        WHEN 6 THEN 'Auxiliar de Enfermagem'
        ELSE 'Analista de Sistemas'
    END,
    CASE (n % 8)
        WHEN 0 THEN 'UTI'
        WHEN 1 THEN 'Emergência'
        WHEN 2 THEN 'Hemíodialise'
        WHEN 3 THEN 'Oncologia'
        WHEN 4 THEN 'Administrativo'
        WHEN 5 THEN 'Recepção'
        WHEN 6 THEN 'Centro Cirúrgico'
        ELSE 'Enfermaria'
    END,
    CAST(2800 + ((n * 173) % 5200) AS DECIMAL(10,2)),
    DATEADD(DAY, -((n * 19) % 4000), CONVERT(DATE, '2026-01-01'))
FROM Nomes;
GO

/* =========================
   5. INSERT DE 300 INTERNAÇÕES
   ========================= */

;WITH Numeros AS
(
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
)
INSERT INTO dbo.Internacoes
    (IdPaciente, DataEntrada, DataSaida, TipoInternacao, Leito)
SELECT
    ((n - 1) % 500) + 1,
    DATEADD(DAY, -((n * 3) % 330), CONVERT(DATE, '2026-12-01')),
    CASE WHEN n % 5 = 0 THEN NULL
         ELSE DATEADD(DAY, 1 + (n % 20),
                      DATEADD(DAY, -((n * 3) % 330), CONVERT(DATE, '2026-12-01')))
    END,
    CASE (n % 4)
        WHEN 0 THEN 'Clínica'
        WHEN 1 THEN 'Cirúrgica'
        WHEN 2 THEN 'UTI'
        ELSE 'Observação'
    END,
    CONCAT('L', RIGHT('000' + CAST((n % 80) + 1 AS VARCHAR(3)), 3))
FROM Numeros;
GO

/* =========================
   6. CONFERÊNCIA DA CARGA
   ========================= */

SELECT 'Pacientes' AS Tabela, COUNT(*) AS Total FROM dbo.Pacientes
UNION ALL
SELECT 'Funcionarios', COUNT(*) FROM dbo.Funcionarios
UNION ALL
SELECT 'Setores', COUNT(*) FROM dbo.Setores
UNION ALL
SELECT 'Internacoes', COUNT(*) FROM dbo.Internacoes;
GO
