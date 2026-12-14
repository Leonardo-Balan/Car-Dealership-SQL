-- Executar numa base de dados nova e vazia.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

CREATE TABLE Funcionarios (
    id_funcionario INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nif VARCHAR(11) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    salario_base DECIMAL(10, 2) NOT NULL,
    data_admissao DATE NOT NULL,
    contacto VARCHAR(20) NOT NULL);

CREATE TABLE Clientes (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nif VARCHAR(11) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100));

CREATE TABLE Carros (
    id_carro INT IDENTITY(1,1) PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano INT NOT NULL,
    preco_venda DECIMAL(10, 2) NOT NULL,
    KM INT NOT NULL,
    estado NVARCHAR(20) NOT NULL CHECK (estado IN (N'Disponível', N'Vendido')));

CREATE TABLE Vendas (
    id_venda INT IDENTITY(1,1) PRIMARY KEY,
    id_carro INT NOT NULL UNIQUE,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,
    data_venda DATE NOT NULL,
    valor_final DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Vendas_Carros FOREIGN KEY (id_carro) REFERENCES Carros(id_carro),
    CONSTRAINT FK_Vendas_Clientes FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    CONSTRAINT FK_Vendas_Funcionarios FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id_funcionario));

CREATE TABLE EntradasEstoque (
    id_carro INT PRIMARY KEY REFERENCES Carros(id_carro),
    data_entrada DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL CHECK (valor > 0)
);

ALTER TABLE Carros ADD CHECK (preco_venda > 0 AND KM >= 0);
ALTER TABLE Vendas ADD CHECK (valor_final > 0);
CREATE INDEX idx_Carros_Marca ON Carros (marca);
COMMIT;
GO
