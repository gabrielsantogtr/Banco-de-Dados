SET NAMES utf8mb4;
-- Açaíteria do Vini | DQL | MySQL 8.0.46
USE acaiteria_vini_etapa2;
-- 3. Após o primeiro bloco DML, execute até antes da ETAPA 3. Confira os IDs.
-- 5. Após os cenários 6 e 7, execute a ETAPA 3.

-- Conferência 1: quantidade de registros por tabela (mínimo de 5).
SELECT 'Cliente' AS Tabela, COUNT(*) AS Registros FROM Cliente
UNION ALL SELECT 'Categoria', COUNT(*) FROM Categoria
UNION ALL SELECT 'Fornecedor', COUNT(*) FROM Fornecedor
UNION ALL SELECT 'Produto', COUNT(*) FROM Produto
UNION ALL SELECT 'Adicional', COUNT(*) FROM Adicional
UNION ALL SELECT 'Pedido', COUNT(*) FROM Pedido
UNION ALL SELECT 'Item_pedido', COUNT(*) FROM Item_pedido
UNION ALL SELECT 'Item_adicional', COUNT(*) FROM Item_adicional
UNION ALL SELECT 'Pagamento', COUNT(*) FROM Pagamento;
-- Resultado encontrado:
-- +----------------+-----------+
-- | Tabela         | Registros |
-- +----------------+-----------+
-- | Cliente        |         6 |
-- | Categoria      |         5 |
-- | Fornecedor     |         5 |
-- | Produto        |         8 |
-- | Adicional      |         6 |
-- | Pedido         |         6 |
-- | Item_pedido    |         7 |
-- | Item_adicional |        11 |
-- | Pagamento      |         5 |
-- +----------------+-----------+

-- Conferência 2: compara o total do pedido com a soma de itens e adicionais.
SELECT p.Id_pedido, p.Status_pedido, p.Valor_total,
       COALESCE(prod.total_produtos,0) + COALESCE(ad.total_adicionais,0) AS Total_calculado
FROM Pedido p
LEFT JOIN (
 SELECT Id_pedido, SUM(Quantidade * Preco_unitario) AS total_produtos
 FROM Item_pedido GROUP BY Id_pedido
) prod ON prod.Id_pedido = p.Id_pedido
LEFT JOIN (
 SELECT ip.Id_pedido, SUM(ia.Quantidade * ia.Preco_unitario) AS total_adicionais
 FROM Item_adicional ia
 JOIN Item_pedido ip ON ip.Id_item = ia.Id_item
 GROUP BY ip.Id_pedido
) ad ON ad.Id_pedido = p.Id_pedido
ORDER BY p.Id_pedido;
-- Resultado encontrado:
-- +-----------+---------------+-------------+-----------------+
-- | Id_pedido | Status_pedido | Valor_total | Total_calculado |
-- +-----------+---------------+-------------+-----------------+
-- |         1 | Entregue      |       34.50 |           34.50 |
-- |         2 | Entregue      |       29.50 |           29.50 |
-- |         3 | Entregue      |       23.50 |           23.50 |
-- |         4 | Entregue      |       34.50 |           34.50 |
-- |         5 | Entregue      |       19.50 |           19.50 |
-- |         6 | Em preparo    |        9.00 |            9.00 |
-- +-----------+---------------+-------------+-----------------+

-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)

-- 1. Conferir preço anterior do açaí pequeno.
SELECT Id_produto, Nome, Preco FROM Produto WHERE Nome = 'Açaí 300 ml';
-- Resultado encontrado:
-- +------------+---------------+-------+
-- | Id_produto | Nome          | Preco |
-- +------------+---------------+-------+
-- |          1 | Açaí 300 ml   | 17.50 |
-- +------------+---------------+-------+


-- 2. Conferir preço anterior do açaí médio.
SELECT Id_produto, Nome, Preco FROM Produto WHERE Nome = 'Açaí 500 ml';
-- Resultado encontrado:
-- +------------+---------------+-------+
-- | Id_produto | Nome          | Preco |
-- +------------+---------------+-------+
-- |          2 | Açaí 500 ml   | 24.00 |
-- +------------+---------------+-------+


-- 3. Conferir preço anterior do creme de Ninho.
SELECT Id_produto, Nome, Preco FROM Produto WHERE Nome = 'Creme de Ninho 300 ml';
-- Resultado encontrado:
-- +------------+-----------------------+-------+
-- | Id_produto | Nome                  | Preco |
-- +------------+-----------------------+-------+
-- |          3 | Creme de Ninho 300 ml | 18.00 |
-- +------------+-----------------------+-------+


-- 4. Localizar o endereço anterior de José.
SELECT Id_cliente, Nome, Endereco FROM Cliente WHERE Nome = 'José Silva';
-- Resultado encontrado:
-- +------------+-------------+----------------------------------+
-- | Id_cliente | Nome        | Endereco                         |
-- +------------+-------------+----------------------------------+
-- |          1 | José Silva  | Rua Principal, 12, Baía Formosa  |
-- +------------+-------------+----------------------------------+


-- 5. Localizar o endereço anterior de Maria.
SELECT Id_cliente, Nome, Endereco FROM Cliente WHERE Nome = 'Maria Oliveira';
-- Resultado encontrado:
-- +------------+----------------+-----------------------------------+
-- | Id_cliente | Nome           | Endereco                          |
-- +------------+----------------+-----------------------------------+
-- |          2 | Maria Oliveira | Rua das Flores, 45, Baía Formosa  |
-- +------------+----------------+-----------------------------------+


-- 6. Localizar o pedido de Ana para registrar a conferência da entrega.
SELECT p.Id_pedido, c.Nome, p.Data_pedido, p.Status_pedido, p.Observacao
FROM Pedido p INNER JOIN Cliente c ON c.Id_cliente = p.Id_cliente
WHERE c.Nome = 'Ana Costa' AND p.Data_pedido = '2026-11-09 15:05:00';
-- Resultado encontrado:
-- +-----------+-----------+---------------------+---------------+------------------+
-- | Id_pedido | Nome      | Data_pedido         | Status_pedido | Observacao       |
-- +-----------+-----------+---------------------+---------------+------------------+
-- |         3 | Ana Costa | 2026-11-09 15:05:00 | Entregue      | Sem observação   |
-- +-----------+-----------+---------------------+---------------+------------------+


-- 7. Localizar o pedido de Pedro para registrar a conferência do pagamento.
SELECT p.Id_pedido, c.Nome, p.Data_pedido, p.Status_pedido, p.Observacao
FROM Pedido p INNER JOIN Cliente c ON c.Id_cliente = p.Id_cliente
WHERE c.Nome = 'Pedro Almeida' AND p.Data_pedido = '2026-11-09 15:40:00';
-- Resultado encontrado:
-- +-----------+---------------+---------------------+---------------+------------------+
-- | Id_pedido | Nome          | Data_pedido         | Status_pedido | Observacao       |
-- +-----------+---------------+---------------------+---------------+------------------+
-- |         4 | Pedro Almeida | 2026-11-09 15:40:00 | Entregue      | Sem observação   |
-- +-----------+---------------+---------------------+---------------+------------------+


-- 8. Identificar o pedido antigo de Lucas que ainda está em preparo.
SELECT p.Id_pedido, c.Nome, p.Data_pedido, p.Status_pedido, p.Observacao
FROM Pedido p INNER JOIN Cliente c ON c.Id_cliente = p.Id_cliente
WHERE c.Nome = 'Lucas Santos' AND p.Data_pedido = '2026-11-09 17:20:00';
-- Resultado encontrado:
-- +-----------+--------------+---------------------+---------------+------------------+
-- | Id_pedido | Nome         | Data_pedido         | Status_pedido | Observacao       |
-- +-----------+--------------+---------------------+---------------+------------------+
-- |         6 | Lucas Santos | 2026-11-09 17:20:00 | Em preparo    | Sem observação   |
-- +-----------+--------------+---------------------+---------------+------------------+


-- INVESTIGAÇÃO PARA EXPURGO (DELETES)

-- Cliente de teste: verificar se existem pedidos vinculados.
SELECT t.Id_cliente, t.Nome, COUNT(f.Id_pedido) AS Dependencias
FROM Cliente t LEFT JOIN Pedido f ON f.Id_cliente = t.Id_cliente
WHERE t.Nome = 'TESTE - Cliente'
GROUP BY t.Id_cliente, t.Nome;
-- Resultado encontrado:
-- +------------+-----------------+--------------+
-- | Id_cliente | Nome            | Dependencias |
-- +------------+-----------------+--------------+
-- |          6 | TESTE - Cliente |            0 |
-- +------------+-----------------+--------------+


-- Produto de teste: verificar se aparece em algum item de pedido.
SELECT t.Id_produto, t.Nome, COUNT(f.Id_item) AS Dependencias
FROM Produto t LEFT JOIN Item_pedido f ON f.Id_produto = t.Id_produto
WHERE t.Nome = 'TESTE - Produto'
GROUP BY t.Id_produto, t.Nome;
-- Resultado encontrado:
-- +------------+-----------------+--------------+
-- | Id_produto | Nome            | Dependencias |
-- +------------+-----------------+--------------+
-- |          7 | TESTE - Produto |            0 |
-- +------------+-----------------+--------------+


-- Adicional de teste: verificar se foi utilizado em algum pedido.
SELECT t.ID_adicional, t.Nome, COUNT(f.Id_item_adicional) AS Dependencias
FROM Adicional t LEFT JOIN Item_adicional f ON f.ID_adicional = t.ID_adicional
WHERE t.Nome = 'TESTE - Adicional'
GROUP BY t.ID_adicional, t.Nome;
-- Resultado encontrado:
-- +--------------+-------------------+--------------+
-- | ID_adicional | Nome              | Dependencias |
-- +--------------+-------------------+--------------+
-- |            6 | TESTE - Adicional |            0 |
-- +--------------+-------------------+--------------+


-- Os três registros não possuem dependências e podem ser removidos diretamente.
-- Se houver dependências no MySQL, não execute o DELETE; investigue novamente.
-- Em um expurgo autorizado de pedido, Item_adicional deve sair antes de
-- Item_pedido; Pagamento e Item_pedido devem sair antes de Pedido,
-- e Pedido antes de Cliente. Não se deve excluir histórico de vendas legítimas.

-- ETAPA 3 - RELATÓRIOS GERENCIAIS (após o saneamento)

-- 3.1 Quais produtos foram vendidos, para quais clientes e quando?
-- Subtotal dos produtos sem adicionais, usando o preço histórico da venda.
SELECT p.Id_pedido, p.Data_pedido, c.Nome AS Cliente, pr.Nome AS Produto,
       i.Quantidade, i.Preco_unitario, i.Quantidade * i.Preco_unitario AS Subtotal
FROM Pedido p
INNER JOIN Cliente c ON c.Id_cliente = p.Id_cliente
INNER JOIN Item_pedido i ON i.Id_pedido = p.Id_pedido
INNER JOIN Produto pr ON pr.Id_produto = i.Id_produto
WHERE p.Status_pedido = 'Entregue'
ORDER BY p.Data_pedido DESC, Subtotal DESC, i.Id_item;
-- Resultado encontrado:
-- +-----------+---------------------+----------------+------------------------+------------+----------------+----------+
-- | Id_pedido | Data_pedido         | Cliente        | Produto                | Quantidade | Preco_unitario | Subtotal |
-- +-----------+---------------------+----------------+------------------------+------------+----------------+----------+
-- |         5 | 2026-11-09 16:15:00 | Lucas Santos   | Sobremesa de morango   |          1 |          14.00 |    14.00 |
-- |         4 | 2026-11-09 15:40:00 | Pedro Almeida  | Combo da casa          |          1 |          29.00 |    29.00 |
-- |         3 | 2026-11-09 15:05:00 | Ana Costa      | Creme de Ninho 300 ml  |          1 |          18.00 |    18.00 |
-- |         2 | 2026-11-09 14:35:00 | Maria Oliveira | Açaí 500 ml            |          1 |          24.00 |    24.00 |
-- |         1 | 2026-11-09 14:10:00 | José Silva     | Açaí 300 ml            |          1 |          17.50 |    17.50 |
-- |         1 | 2026-11-09 14:10:00 | José Silva     | Suco de acerola 300 ml |          1 |           9.00 |     9.00 |
-- +-----------+---------------------+----------------+------------------------+------------+----------------+----------+


-- 3.2 Quais produtos ativos ainda não aparecem em nenhum pedido?
SELECT pr.Id_produto, pr.Nome AS Produto, c.Nome AS Categoria, pr.Estoque
FROM Produto pr
LEFT JOIN Categoria c ON c.ID_categoria = pr.ID_categoria
LEFT JOIN Item_pedido i ON i.Id_produto = pr.Id_produto
WHERE i.Id_item IS NULL AND pr.Ativo = TRUE
ORDER BY pr.Nome;
-- Resultado encontrado:
-- +------------+---------------+-----------+---------+
-- | Id_produto | Produto       | Categoria | Estoque |
-- +------------+---------------+-----------+---------+
-- |          8 | Açaí 700 ml   | Açaís     |      15 |
-- +------------+---------------+-----------+---------+


-- 3.3 Quais categorias geram maior receita em produtos entregues?
-- Não inclui adicionais; um pedido pode aparecer em mais de uma categoria.
SELECT c.Nome AS Categoria, COUNT(DISTINCT p.Id_pedido) AS Pedidos,
       SUM(i.Quantidade) AS Unidades,
       SUM(i.Quantidade * i.Preco_unitario) AS Receita_produtos
FROM Categoria c
INNER JOIN Produto pr ON pr.ID_categoria = c.ID_categoria
INNER JOIN Item_pedido i ON i.Id_produto = pr.Id_produto
INNER JOIN Pedido p ON p.Id_pedido = i.Id_pedido
WHERE p.Status_pedido = 'Entregue'
GROUP BY c.ID_categoria, c.Nome
ORDER BY Receita_produtos DESC, c.Nome;
-- Resultado encontrado:
-- +------------+---------+----------+------------------+
-- | Categoria  | Pedidos | Unidades | Receita_produtos |
-- +------------+---------+----------+------------------+
-- | Açaís      |       2 |        2 |            41.50 |
-- | Combos     |       1 |        1 |            29.00 |
-- | Cremes     |       1 |        1 |            18.00 |
-- | Sobremesas |       1 |        1 |            14.00 |
-- | Bebidas    |       1 |        1 |             9.00 |
-- +------------+---------+----------+------------------+
