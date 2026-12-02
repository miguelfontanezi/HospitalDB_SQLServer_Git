USE HospitalDB
/*
PROJETO: HospitalDB
ASSUNTO: SELECT e ALIAS
EXERCÍCIO: 04 - Consulte os setores exibindo NomeSetor e Responsavel
Utilize Alias para renomear as colunas

OBJETIVO:
Consultar Nome do Setor e Responsável pelo setor e renomear as colunas com Alias.
*/

SELECT
	NomeSetor AS 'Nome do Setor',
	Responsavel AS 'ResponsavelSetor'
FROM Setores