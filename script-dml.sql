SET NAMES utf8mb4;
-- Açaiteria do Vini, Baía Formosa/RN
-- 2. Após o DDL, execute até a pausa antes do cenário 6. Depois confira as consultas no DQL.
-- 4. Se os resultados coincidirem, selecione de START TRANSACTION antes do cenário 6 até o último COMMIT.
USE acaiteria_vini_etapa2;
START TRANSACTION;

-- Cenário 1: Organização da loja antes de começar a atender.
-- O Vini separou os tamanhos de açaí, cremes e adicionais do cardápio.
INSERT INTO Categoria (ID_categoria, Nome, Descricao, Ativa) VALUES
(1,'Açaís','Copos de açaí',1),
(2,'Cremes','Cremes de sabores variados',1),
(3,'Bebidas','Bebidas para acompanhar',1),
(4,'Combos','Promoções com mais de um item',1),
(5,'Sobremesas','Outras opções doces',1);


INSERT INTO Fornecedor (Id_fornecedor, Nome, Telefone, Cidade, Ativo) VALUES
(1,'Distribuidora Potiguar','84990001001','Natal',1),
(2,'Frutas do Litoral','84990001002','Baía Formosa',1),
(3,'Laticínios Nordeste','84990001003','Parnamirim',1),
(4,'Embalagens RN','84990001004','Natal',1),
(5,'Doces da Vila','84990001005','Canguaretama',1);

INSERT INTO Produto (Id_produto, Nome, Descricao, Preco, Estoque, ID_categoria, Id_fornecedor) VALUES
(1,'Açaí 300 ml','Copo pequeno',17.50,39,1,1),
(2,'Açaí 500 ml','Copo médio',24.00,34,1,1),
(3,'Creme de Ninho 300 ml','Creme de leite em pó',18.00,24,2,3),
(4,'Suco de acerola 300 ml','Suco natural',9.00,29,3,2),
(5,'Combo da casa','Combo promocional',29.00,19,4,4),
(6,'Sobremesa de morango','Sobremesa gelada',14.00,17,5,5);

INSERT INTO Adicional (ID_adicional, Nome, Descricao, Preco, Disponivel) VALUES
(1,'Granola','Porção de granola',3.00,1),
(2,'Banana','Banana cortada',2.00,1),
(3,'Leite em pó','Porção de leite em pó',3.50,1),
(4,'Leite condensado','Cobertura de leite condensado',3.00,1),
(5,'Granulado','Granulado de chocolate',2.50,1);

-- Cenário 2: Cadastros feitos para receber pedidos pelo WhatsApp.
INSERT INTO Cliente (Id_cliente, Nome, Telefone, Endereco, Data_nascimento) VALUES
(1,'José Silva','84988881001','Rua Principal, 12, Baía Formosa','1990-04-15'),
(2,'Maria Oliveira','84988881002','Rua das Flores, 45, Baía Formosa','1995-06-22'),
(3,'Ana Costa','84988881003','Rua do Porto, 8, Baía Formosa','2001-02-10'),
(4,'Pedro Almeida','84988881004','Rua da Praia, 21, Baía Formosa','1988-09-05'),
(5,'Lucas Santos','84988881005','Rua Nova, 33, Baía Formosa','1999-12-18');

-- Cenário 3: Movimento do primeiro dia, 09/11/2026.
-- José comprou dois copos diferentes. Maria pediu açaí com banana e leite em pó.
-- Lucas fez outro pedido mais tarde, que ainda está em preparo.
INSERT INTO Pedido (Id_pedido, Id_cliente, Data_pedido, Status_pedido, Valor_total, Canal) VALUES
(1,1,'2026-11-09 14:10:00','Entregue',34.50,'WhatsApp'),
(2,2,'2026-11-09 14:35:00','Entregue',29.50,'WhatsApp'),
(3,3,'2026-11-09 15:05:00','Entregue',23.50,'WhatsApp'),
(4,4,'2026-11-09 15:40:00','Entregue',34.50,'WhatsApp'),
(5,5,'2026-11-09 16:15:00','Entregue',19.50,'WhatsApp'),
(6,5,'2026-11-09 17:20:00','Em preparo',9.00,'WhatsApp');

-- Os preços ficam salvos nos itens para não mudar o valor de uma venda antiga.
INSERT INTO Item_pedido (Id_item, Id_pedido, Id_produto, Quantidade, Preco_unitario) VALUES
(1,1,1,1,17.50),
(2,1,4,1,9.00),
(3,2,2,1,24.00),
(4,3,3,1,18.00),
(5,4,5,1,29.00),
(6,5,6,1,14.00),
(7,6,4,1,9.00);

-- Cenário 4: Complementos escolhidos nos pedidos.
-- O suco não leva adicional. O pedido 6 também não tem adicional.
INSERT INTO Item_adicional (Id_item_adicional, Id_item, ID_adicional, Quantidade, Preco_unitario) VALUES
(1,1,1,1,3.00),
(2,1,2,1,2.00),
(3,1,4,1,3.00),
(4,3,3,1,3.50),
(5,3,2,1,2.00),
(6,4,4,1,3.00),
(7,4,5,1,2.50),
(8,5,1,1,3.00),
(9,5,5,1,2.50),
(10,6,3,1,3.50),
(11,6,2,1,2.00);

-- Cenário 5: Pagamentos das cinco vendas concluídas.
-- O pedido 6 continua em preparo e ainda não foi pago.
INSERT INTO Pagamento (Id_pagamento, Id_pedido, Forma_pagamento, Valor_pago, Data_pagamento, Status_pagamento) VALUES
(1,1,'Pix',34.50,'2026-11-09 14:25:00','Confirmado'),
(2,2,'Dinheiro',29.50,'2026-11-09 14:50:00','Confirmado'),
(3,3,'Cartao',23.50,'2026-11-09 15:20:00','Confirmado'),
(4,4,'Pix',34.50,'2026-11-09 15:55:00','Confirmado'),
(5,5,'Dinheiro',19.50,'2026-11-09 16:30:00','Confirmado');

-- O suco do pedido em preparo ainda não saiu do estoque.
-- Os saldos dos INSERTs já descontam uma unidade de cada produto vendido nos cinco pedidos entregues.
COMMIT;


-- ETAPA 2 - Preparação do cenário de auditoria (dados fictícios).
-- Rodar este bloco antes das investigações do script-dql.sql.
-- Simula três cadastros de teste esquecidos e um novo produto ainda sem vendas.
INSERT INTO Cliente (Nome, Telefone, Endereco, Data_nascimento)
VALUES ('TESTE - Cliente', '00000000001', 'Cadastro de teste', NULL);

INSERT INTO Produto (Nome, Descricao, Preco, Estoque, ID_categoria, Id_fornecedor)
SELECT 'TESTE - Produto', 'Cadastro de teste', 0, 0, c.ID_categoria, f.Id_fornecedor
FROM Categoria c CROSS JOIN Fornecedor f
WHERE c.Nome = 'Açaís' AND f.Nome = 'Distribuidora Potiguar';

INSERT INTO Adicional (Nome, Descricao, Preco, Disponivel)
VALUES ('TESTE - Adicional', 'Cadastro de teste', 0, 0);

INSERT INTO Produto (Nome, Descricao, Preco, Estoque, ID_categoria, Id_fornecedor)
SELECT 'Açaí 700 ml', 'Novo tamanho do cardápio', 32.00, 15, c.ID_categoria, f.Id_fornecedor
FROM Categoria c CROSS JOIN Fornecedor f
WHERE c.Nome = 'Açaís' AND f.Nome = 'Distribuidora Potiguar';

-- PARE AQUI: execute as investigações de UPDATE e DELETE no script-dql.sql.
-- Os IDs abaixo foram conferidos no MySQL com os dados deste exercício.
-- Confirme os IDs e os valores anteriores no MySQL antes de executar os blocos abaixo.

START TRANSACTION;
-- Cenário 6 — Auditoria e Atualização Cadastral/Operacional
-- Reajuste de preços do cardápio; os preços históricos dos itens não mudam.
UPDATE Produto SET Preco = 18.50 WHERE Id_produto = 1 AND Nome = 'Açaí 300 ml' AND Preco = 17.50;
UPDATE Produto SET Preco = 25.00 WHERE Id_produto = 2 AND Nome = 'Açaí 500 ml' AND Preco = 24.00;
UPDATE Produto SET Preco = 19.00 WHERE Id_produto = 3 AND Nome = 'Creme de Ninho 300 ml' AND Preco = 18.00;

-- Correção simulada dos endereços informados pelos clientes.
UPDATE Cliente SET Endereco = 'Rua Principal, 18, Baía Formosa' WHERE Id_cliente = 1 AND Nome = 'José Silva' AND Endereco = 'Rua Principal, 12, Baía Formosa';
UPDATE Cliente SET Endereco = 'Rua das Flores, 50, Baía Formosa' WHERE Id_cliente = 2 AND Nome = 'Maria Oliveira' AND Endereco = 'Rua das Flores, 45, Baía Formosa';

-- Registro das observações da auditoria simulada, sem alterar o status das vendas.
UPDATE Pedido SET Observacao = 'Entrega confirmada na auditoria' WHERE Id_pedido = 3 AND Data_pedido = '2026-11-09 15:05:00' AND Observacao = 'Sem observação';
UPDATE Pedido SET Observacao = 'Pagamento conferido na auditoria' WHERE Id_pedido = 4 AND Data_pedido = '2026-11-09 15:40:00' AND Observacao = 'Sem observação';
UPDATE Pedido SET Observacao = 'Pedido antigo; confirmar situação com a loja' WHERE Id_pedido = 6 AND Data_pedido = '2026-11-09 17:20:00' AND Observacao = 'Sem observação';

-- Cenário 7 — Expurgo de Registros Inválidos
-- Apenas cadastros de teste sem dependências. As chaves estrangeiras continuam ativas.
DELETE FROM Cliente WHERE Id_cliente = 6 AND Nome = 'TESTE - Cliente'
AND NOT EXISTS (SELECT 1 FROM Pedido WHERE Id_cliente = 6);
DELETE FROM Produto WHERE Id_produto = 7 AND Nome = 'TESTE - Produto'
AND NOT EXISTS (SELECT 1 FROM Item_pedido WHERE Id_produto = 7);
DELETE FROM Adicional WHERE ID_adicional = 6 AND Nome = 'TESTE - Adicional'
AND NOT EXISTS (SELECT 1 FROM Item_adicional WHERE ID_adicional = 6);

COMMIT;
-- Execute os relatórios gerenciais no script-dql.sql após o saneamento.
