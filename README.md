# Açaíteria do Vini — Banco de Dados

📌 Sobre o projeto

O Açaíteria do Vini é um projeto acadêmico de banco de dados desenvolvido com o objetivo de organizar e gerenciar as informações de uma pequena açaíteria localizada em Baía Formosa/RN.

O estabelecimento recebe pedidos principalmente pelo WhatsApp e oferece diferentes opções de açaí, cremes e adicionais, como banana, granola, leite em pó e leite condensado.

A proposta é desenvolver uma estrutura de banco de dados capaz de organizar os principais processos do negócio, incluindo cadastro de clientes, produtos, fornecedores, pedidos, adicionais e pagamentos.

O projeto utiliza MySQL e contempla a criação da estrutura, inserção de dados, manutenção evolutiva, saneamento e consultas para geração de informações gerenciais.

🎯 Objetivos

Organizar os dados e processos da açaíteria.

Desenvolver um banco de dados relacional.

Aplicar conceitos de DDL, DML e DQL.

Implementar relacionamentos utilizando chaves primárias e estrangeiras.

Garantir a integridade e a consistência dos dados.

Corrigir inconsistências e realizar saneamento de registros.

Criar consultas para auxiliar na análise e tomada de decisões.

🛠️ Tecnologias utilizadas

MySQL: sistema gerenciador de banco de dados.

SQL: linguagem utilizada para criação, manipulação e consulta dos dados.

Draw.io: ferramenta utilizada na elaboração do diagrama do banco de dados.

Git e GitHub: controle de versão e armazenamento do projeto.

🗄️ Estrutura do banco de dados

O banco de dados possui nove tabelas principais:

Tabela

Finalidade

Cliente

Armazena os dados dos clientes.

Categoria

Organiza os produtos por categoria.

Fornecedor

Registra os fornecedores.

Produto

Armazena os produtos disponíveis.

Adicional

Registra os complementos disponíveis.

Pedido

Armazena os pedidos realizados.

Item_pedido

Registra os produtos de cada pedido.

Item_adicional

Relaciona os adicionais aos itens dos pedidos.

Pagamento

Registra as informações dos pagamentos.

📂 Organização dos arquivos

Arquivo

Descrição

script-ddl.sql

Criação e evolução da estrutura do banco de dados.

script-dml.sql

Inserção, atualização e exclusão de registros.

script-dql.sql

Consultas, investigações e relatórios gerenciais.

Açaiteria.drawio

Diagrama de modelagem do banco de dados.

acaiteria_BD.sql

Primeira versão do exercício, mantida como histórico.

⚙️ Funcionalidades e recursos implementados

1. DDL — Definição de dados

Criação do banco de dados.

Criação das nove tabelas.

Definição de chaves primárias e estrangeiras.

Aplicação de restrições de integridade.

Evolução da estrutura utilizando comandos ALTER TABLE.

2. DML — Manipulação de dados

Cadastro de clientes, produtos e fornecedores.

Registro de pedidos e pagamentos.

Atualização de informações cadastrais e operacionais.

Exclusão de registros de teste.

Saneamento de dados para melhorar a consistência das informações.

3. DQL — Consulta de dados

Conferência dos registros cadastrados.

Investigação de possíveis inconsistências.

Consulta de pedidos e seus respectivos itens.

Cálculo de valores considerando produtos e adicionais.

Consultas e relatórios gerenciais.

📋 Regras de negócio

Cada cliente possui um identificador próprio.

O telefone dos clientes não pode ser repetido.

Cada produto pertence a uma categoria e possui um fornecedor.

Preços e estoques não podem apresentar valores negativos.

Um pedido pertence a um cliente e pode conter vários itens.

Cada item registra o preço praticado no momento da compra.

Os itens podem possuir adicionais.

Os pedidos possuem diferentes situações, como pendente, em preparo, pronto, entregue ou cancelado.

Os pagamentos registram forma, valor, data e situação.
