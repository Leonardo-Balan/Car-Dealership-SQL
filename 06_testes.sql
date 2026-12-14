-- Executar após os passos 01 a 05, sem modificar os dados da demonstração.
IF (SELECT COUNT(*) FROM vw_RelatorioVendas) <> 7
    THROW 50002, 'Esperavam-se sete vendas.', 1;
IF (SELECT SUM(valor_final) FROM Vendas) <> 130400.00
    THROW 50003, 'Total de vendas incorreto.', 1;
IF EXISTS (
    SELECT 1 FROM Carros c LEFT JOIN Vendas v ON c.id_carro = v.id_carro
    WHERE (c.estado = N'Vendido' AND v.id_venda IS NULL)
       OR (c.estado = N'Disponível' AND v.id_venda IS NOT NULL)
)
    THROW 50004, 'Inconsistência entre stock e vendas.', 1;
IF NOT EXISTS (SELECT 1 FROM EntradasEstoque)
    THROW 50005, 'Faltam entradas de stock.', 1;

SELECT COUNT(*) AS vendas, SUM(valor_final) AS faturacao FROM Vendas;
SELECT COUNT(*) AS entradas FROM EntradasEstoque;
PRINT 'Testes concluídos com sucesso.';
