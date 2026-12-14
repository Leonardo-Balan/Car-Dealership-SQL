-- Dados de demonstração. Os identificadores fiscais são fictícios.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
INSERT INTO Funcionarios (nome,nif,cargo,salario_base,data_admissao,contacto)
SELECT CONCAT('Colaborador ', n), CONCAT('F-', n), 'Vendedor', 1200, '20250101', CONCAT('Ext. ', n)
FROM (VALUES (1),(2),(3),(4),(5),(6),(7)) AS dados(n);

INSERT INTO Clientes (nome,nif,telefone,email)
SELECT CONCAT('Cliente ', n), CONCAT('C-', n), NULL, CONCAT('cliente', n, '@example.com')
FROM (VALUES (1),(2),(3),(4),(5),(6)) AS dados(n);

INSERT INTO Carros (marca, modelo, ano, preco_venda, KM, estado)
VALUES ('Fiat', '500', 2018, 12500.00, 65000, 'Vendido'),
('Volkswagen', 'Golf', 2020, 22000.00, 45000, 'Vendido'),
('BMW', 'Série 3', 2019, 29500.00, 80000, 'Vendido'),
('Renault', 'Clio', 2017, 9800.00, 110000, 'Vendido'),
('Peugeot', '208', 2021, 16500.00, 32000, 'Vendido'),
('Mercedes-Benz', 'Classe A', 2018, 24000.00, 95000, 'Vendido'),
('Toyota', 'Yaris', 2022, 18900.00, 15000, N'Disponível'),
('Ford', 'Focus', 2016, 11200.00, 135000, N'Disponível'),
('Audi', 'A3', 2020, 26000.00, 50000, N'Disponível'),
('Nissan', 'Qashqai', 2019, 19800.00, 75000, N'Disponível');

INSERT INTO Vendas (id_carro, id_cliente, id_funcionario, data_venda, valor_final)
VALUES (1, 1, 3, '2026-01-15', 12000.00),
(2, 2, 4, '2026-02-10', 21500.00),
(3, 3, 5, '2026-03-01', 29000.00),
(4, 4, 3, '2026-03-22', 9500.00),
(5, 5, 6, '2026-04-05', 16000.00),
(6, 6, 7, '2026-05-12', 23500.00);
COMMIT;
GO
