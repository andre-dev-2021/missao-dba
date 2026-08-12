# AGENTS.md

## Visão geral

Trabalho acadêmico para disciplina de 'Gerenciamento de Bancos de Dados'. O repositório é contido em sua maior parte de scripts SQL e diagramas de modelagem. Não há aplicação ou código rodando sobre o banco; o foco é versionar os scripts e modelos de dados.

## Stack

- **SGDB**: MariaDB v10.4.2
- **Linguagem principal**: SQL (DDL, DML e DCL)
- **Diagramas**: arquivos de modelagem ER

## Estrutura do repositório

```
/sql/       scripts DDL (definição das tabelas) e DML (dados de exemplo)
/docs/      diagramas ER
README.md   descrição do projeto
```

## Convenções

- Nomes de tabelas e colunas em `snake_case`, minúsculas e sem acentos.
- Nomes de tabelas no plural (ex: `clientes`, `pedidos`)
- Chaves primárias nomeadas como `id`.
- Chaves estrangeiras nomeadas como `<nome_tabela_singular>_id` (ex: `cliente_id`).
- Nomes de arquivos em `snake_case`, maíusculas e sem acentos. (ex: `SCHEMA_TABELAS.sql`).
- Comentar trechos de SQL complexos.

## Restrições

- Usar apenas sintaxe compatível com **MariaDB** (evitar funções específicas de PostgreSQL, SQL Server, etc.).
