-- Alterando tabela e inserindo coluna Zipcode
ALTER TABLE tbcostumer
ADD Zipcode varchar(10);

-- Utilizando a função Isnull e Coalesce
SELECT Code, Nome, Address, ISNULL(Zipcode, 'Sem Cep') AS Zipcode
FROM tbcostumer;

-- Atualizando registro

UPDATE tbcostumer
SET
	Zipcode = '88110645'
WHERE Code = 3
go