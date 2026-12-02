USE HospitalDB
/*
PROJETO: HospitalDB
ASSUNTO: SELECT e ALIAS
EXERCÍCIO: 03 - Consulte os funcionários exibindo Nome, Cargo e Salario
Utilize Alias para apresentar: Nome do Funcionario, Função e Remuneração

OBJETIVO:
Exibir Nome do Funcionario, Função e Remuneração e renomeação de colunas com Alias.
*/

SELECT
	Nome AS 'NomeFuncionario',
	Cargo AS 'Função',
	Salario AS 'Remuneração'
FROM Funcionarios;