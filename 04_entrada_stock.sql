SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @Novos TABLE (id_carro INT, marca VARCHAR(50), modelo VARCHAR(50), ano INT, preco_venda DECIMAL(10,2), KM INT, estado VARCHAR(20));
    INSERT INTO dbo.Carros (marca, modelo, ano, preco_venda, KM, estado)
    OUTPUT inserted.id_carro, inserted.marca, inserted.modelo, inserted.ano, inserted.preco_venda, inserted.KM, inserted.estado INTO @Novos
    SELECT N.marca, N.modelo, N.ano, N.preco, N.KM, N'Disponível'
    FROM (VALUES
        ('Honda', 'Civic', 2020, 21500.00, 58000),
        ('Hyundai', 'i20', 2021, 14900.00, 35000),
        ('Kia', 'Sportage', 2019, 22900.00, 72000),
        ('SEAT', 'Ibiza', 2022, 16900.00, 28000),
        ('Skoda', 'Octavia', 2020, 20500.00, 64000),
        ('Opel', 'Corsa', 2021, 13900.00, 42000),
        ('Citroen', 'C3', 2020, 12900.00, 51000),
        ('Dacia', 'Sandero', 2023, 14500.00, 18000),
        ('Mazda', 'CX-3', 2019, 18500.00, 69000),
        ('Volvo', 'V40', 2018, 17900.00, 88000)
    ) N(marca, modelo, ano, preco, KM)
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo.Carros C WITH (UPDLOCK, HOLDLOCK)
        WHERE C.marca = N.marca AND C.modelo = N.modelo AND C.ano = N.ano
          AND C.preco_venda = N.preco AND C.KM = N.KM
    );
    INSERT INTO dbo.EntradasEstoque (id_carro, data_entrada, valor)
    SELECT id_carro, CONVERT(date, GETDATE()), preco_venda FROM @Novos;
    COMMIT TRANSACTION;
    SELECT * FROM @Novos ORDER BY id_carro;
    SELECT COUNT(*) AS Quantidade_cadastrada FROM @Novos;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
