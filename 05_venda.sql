-- A atualização condicional reserva o carro antes de criar a venda.
SET XACT_ABORT ON;
DECLARE @carro INT = 7;

BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE Carros SET estado = N'Vendido'
    WHERE id_carro = @carro AND estado = N'Disponível';

    IF @@ROWCOUNT <> 1
        THROW 50001, 'Veículo inexistente ou já vendido.', 1;

    INSERT INTO Vendas (id_carro, id_cliente, id_funcionario, data_venda, valor_final)
    VALUES (@carro, 1, 3, '20260903', 18900.00);

    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    THROW;
END CATCH;

SELECT * FROM Vendas WHERE id_carro = @carro;
