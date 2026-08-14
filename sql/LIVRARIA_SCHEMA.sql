-- LIVRARIA_SCHEMA.sql
-- Criado em: 13/08/2026
-- Autores: André Pereira, Filipe Henrique, Rafael Baraúna.

CREATE DATABASE IF NOT EXISTS livraria_db;

USE livraria_db;

CREATE TABLE IF NOT EXISTS clientes (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    senha_hash  VARCHAR(255) NOT NULL,
    cpf         VARCHAR(11) NOT NULL,
    telefone    VARCHAR(25) NOT NULL
);

CREATE TABLE IF NOT EXISTS enderecos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id  INT NOT NULL,
    logradouro  VARCHAR(100) NOT NULL,
    numero      INT,
    bairro      VARCHAR(100) NOT NULL,
    cidade      VARCHAR(100) NOT NULL,
    uf          VARCHAR(2) NOT NULL,
    cep         VARCHAR(8) NOT NULL,
    CONSTRAINT fk_cliente_id
        FOREIGN KEY (cliente_id)
        REFERENCES clientes (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS livros (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    titulo          VARCHAR(100) NOT NULL,
    isbn            VARCHAR(13) NOT NULL UNIQUE,
    editora         VARCHAR(100) NOT NULL,
    genero          VARCHAR(50),
    edicao          INT,
    valor_unitario  DECIMAL(10, 2) NOT NULL,
    num_paginas     INT,
    idioma          VARCHAR(25)
);

CREATE TABLE IF NOT EXISTS autores (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nome    VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS livro_autor (
    livro_id  INT NOT NULL,
    autor_id  INT NOT NULL,
    CONSTRAINT fk_livro_id
        FOREIGN KEY (livro_id)
        REFERENCES livros (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_autor_id
        FOREIGN KEY (autor_id)
        REFERENCES autores (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    PRIMARY KEY (livro_id, autor_id)
);

CREATE TABLE IF NOT EXISTS pedidos (
    id                    INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id            INT NOT NULL,
    email                 VARCHAR(100) NOT NULL,
    data_criacao          DATETIME DEFAULT CURRENT_TIMESTAMP(),
    data_atualizacao      DATETIME DEFAULT CURRENT_TIMESTAMP()
                          ON UPDATE CURRENT_TIMESTAMP(),
    data_previsao_entrega DATETIME,
    status                VARCHAR(25) DEFAULT 'efetuado',
    CONSTRAINT fk_cliente_ped
        FOREIGN KEY (cliente_id)
        REFERENCES clientes (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS item_pedido (
    pedido_id  INT NOT NULL,
    livro_id   INT NOT NULL,
    quantidade INT NOT NULL,
    subtotal   DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_pedido_itm
        FOREIGN KEY (pedido_id)
        REFERENCES pedidos (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_livro_itm
        FOREIGN KEY (livro_id)
        REFERENCES livros (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    PRIMARY KEY (pedido_id, livro_id)
);