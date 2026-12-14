# Stand de automóveis | SQL Server

Como garantir que um carro só é vendido uma vez? Este projeto de formação no IEFP acompanha o stock de um stand, desde a entrada de veículos até ao relatório de vendas por funcionário.

**T-SQL · SQL Server · Modelação relacional · Transações**

## Modelo de dados

```mermaid
erDiagram
    Clientes ||--o{ Vendas : compra
    Funcionarios ||--o{ Vendas : regista
    Carros ||--o| Vendas : vendido
    Carros ||--o| EntradasEstoque : entrada
```

Cada registo em `Carros` representa um veículo individual. A chave única em `Vendas.id_carro` impede uma segunda venda. O [script de venda](05_venda.sql) só atualiza um veículo disponível. Se a atualização ou a inserção falhar, a transação é revertida.

## Executar no SQL Server Management Studio

Use uma **base de dados nova e vazia**. Os scripts trabalham na base selecionada e não apagam tabelas existentes. Os dados pessoais da demonstração são fictícios.

1. Crie uma base chamada `StandDemo` e selecione-a no SSMS em cada janela de consulta.
2. Execute os ficheiros pela ordem abaixo. Se algum falhar, verifique a mensagem antes de continuar.

| Passo | Resultado |
| --- | --- |
| [01 · Estrutura](01_estrutura.sql) | Cria cinco tabelas, chaves, restrições e um índice por marca. |
| [02 · Dados](02_dados.sql) | Insere dez carros, seis vendas e os respetivos intervenientes. |
| [03 · Relatórios](03_relatorios.sql) | Cria a vista `vw_RelatorioVendas` e demonstra filtros, junções e agregações. |
| [04 · Entrada de stock](04_entrada_stock.sql) | Regista dez veículos adicionais e usa `OUTPUT` para identificar as novas entradas. |
| [05 · Venda](05_venda.sql) | Vende o Toyota Yaris com o ID 7 por 18 900 €. |
| [06 · Testes](06_testes.sql) | Confere vendas, faturação e coerência do stock. |

## Consultar o desempenho comercial

```sql
SELECT Nome_Vendedor, COUNT(*) AS vendas, SUM(valor_final) AS faturacao
FROM vw_RelatorioVendas
GROUP BY Nome_Vendedor
ORDER BY faturacao DESC;
```

No conjunto de demonstração, o Colaborador 3 lidera com **3 vendas e 40 400 €**. O total do stand é de **7 vendas e 130 400 €**.

## Verificar as regras

- Repita o passo 04. A contagem de novos veículos deve ser zero.
- Repita o passo 05. É esperado o erro `50001` porque o veículo já foi vendido.
- Execute o passo 06 novamente. Os totais devem permanecer iguais.

O registo de entradas cobre o lote adicional do passo 04. Para identificar repetições nesse lote, o exemplo compara marca, modelo, ano, preço e quilometragem. Num stand real, dois carros podem partilhar esses atributos. Uma evolução seria usar o número de chassis (VIN).

---

[Leonardo Balan Novaes](https://github.com/Leonardo-Balan) · [LinkedIn](https://www.linkedin.com/in/leonardo-novaes-a04549450/)
