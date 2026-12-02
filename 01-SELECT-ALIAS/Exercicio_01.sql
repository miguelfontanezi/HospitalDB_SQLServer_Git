USE HospitalDB
/*
PROJETO: HospitalDB
ASSUNTO: SELECT e ALIAS
EXERCÍCIO: 01 - Exiba todos os registros da tabela Pacientes.

OBJETIVO:
Exibir todos os pacientes cadastrados.
*/

SELECT
    Nome,
    Sobrenome,
    Sexo,
    DataNascimento,
    Cidade,
    Telefone
FROM Pacientes;