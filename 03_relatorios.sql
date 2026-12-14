CREATE OR ALTER VIEW vw_RelatorioVendas AS
SELECT V.id_venda,C.marca,C.modelo,CL.nome AS Nome_Cliente,F.nome AS Nome_Vendedor,V.data_venda,V.valor_final
FROM Vendas V
INNER JOIN Carros C ON V.id_carro = C.id_carro
INNER JOIN Clientes CL ON V.id_cliente = CL.id_cliente
INNER JOIN Funcionarios F ON V.id_funcionario = F.id_funcionario;
GO
SELECT * FROM vw_RelatorioVendas;

SELECT marca, modelo, preco_venda
FROM Carros
ORDER BY preco_venda ASC;

SELECT marca, modelo, preco_venda, ano
FROM Carros
WHERE preco_venda BETWEEN 15000.00 AND 25000.00;

SELECT id_carro, marca, modelo, preco_venda, estado
FROM Carros
WHERE marca IN ('BMW', 'Mercedes-Benz', 'Audi');

SELECT V.id_venda,F.nome AS Nome_Vendedor,C.marca,C.modelo,CL.nome AS Nome_Cliente,V.valor_final,V.data_venda
FROM Vendas V INNER JOIN Funcionarios F
ON V.id_funcionario = F.id_funcionario INNER JOIN Carros C
ON V.id_carro = C.id_carro INNER JOIN Clientes CL
ON V.id_cliente = CL.id_cliente;

SELECT F.nome AS Nome_Funcionario,F.cargo,V.id_venda,V.valor_final
FROM Funcionarios F LEFT JOIN Vendas V
ON F.id_funcionario = V.id_funcionario;

SELECT F.nome AS Nome_Vendedor,
COUNT(V.id_venda) AS Quantidade_De_Vendas
FROM Vendas V
INNER JOIN Funcionarios F ON V.id_funcionario = F.id_funcionario
GROUP BY F.id_funcionario, F.nome
HAVING COUNT(V.id_venda) > 1;

SELECT nome, telefone, email
FROM Clientes
WHERE id_cliente IN (SELECT id_cliente FROM Vendas);

SELECT nome AS Nome_Pessoa, nif AS Documento, cargo AS Tipo_Relacao
FROM Funcionarios
UNION
SELECT  nome AS Nome_Pessoa, nif AS Documento, 'Cliente' AS Tipo_Relacao
FROM Clientes;
