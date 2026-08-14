-- MOCKDATA.sql
-- Criado em: 13/08/2026
-- Gerado por GEN AI.

USE livraria_db;

INSERT INTO clientes
    (id, nome, email, senha_hash, cpf, telefone)
VALUES
    (1,  'João Silva',        'joao.silva@email.com',        'hash_001', '11111111111', '(11) 98888-1001'),
    (2,  'Maria Oliveira',    'maria.oliveira@email.com',    'hash_002', '22222222222', '(11) 98888-1002'),
    (3,  'Carlos Santos',     'carlos.santos@email.com',     'hash_003', '33333333333', '(11) 98888-1003'),
    (4,  'Ana Souza',         'ana.souza@email.com',         'hash_004', '44444444444', '(11) 98888-1004'),
    (5,  'Pedro Costa',       'pedro.costa@email.com',       'hash_005', '55555555555', '(11) 98888-1005'),
    (6,  'Juliana Lima',      'juliana.lima@email.com',      'hash_006', '66666666666', '(11) 98888-1006'),
    (7,  'Lucas Almeida',     'lucas.almeida@email.com',     'hash_007', '77777777777', '(11) 98888-1007'),
    (8,  'Fernanda Rocha',    'fernanda.rocha@email.com',    'hash_008', '88888888888', '(11) 98888-1008'),
    (9,  'Rafael Martins',    'rafael.martins@email.com',    'hash_009', '99999999999', '(11) 98888-1009'),
    (10, 'Camila Ferreira',   'camila.ferreira@email.com',   'hash_010', '12345678901', '(11) 98888-1010');


-- =========================================================
-- 2. ENDEREÇOS
-- =========================================================

INSERT INTO enderecos
    (id, cliente_id, logradouro, numero, bairro, cidade, uf, cep)
VALUES
    (1,  1,  'Rua das Flores',       '100', 'Centro',       'São Paulo',      'SP', '01001000'),
    (2,  2,  'Av. Paulista',         '1500','Bela Vista',   'São Paulo',      'SP', '01310000'),
    (3,  3,  'Rua Augusta',          '450', 'Consolação',   'São Paulo',      'SP', '01305000'),
    (4,  4,  'Rua Oscar Freire',     '800', 'Pinheiros',    'São Paulo',      'SP', '01426000'),
    (5,  5,  'Rua Vergueiro',        '1200','Vila Mariana', 'São Paulo',      'SP', '04102001'),
    (6,  6,  'Rua Haddock Lobo',     '300', 'Cerqueira César','São Paulo',    'SP', '01414000'),
    (7,  7,  'Rua da Consolação',    '900', 'Consolação',   'São Paulo',      'SP', '01302000'),
    (8,  8,  'Rua Moema',            '250', 'Moema',        'São Paulo',      'SP', '04523000'),
    (9,  9,  'Rua Faria Lima',       '1800','Itaim Bibi',   'São Paulo',      'SP', '01451001'),
    (10, 10, 'Rua Liberdade',        '75',  'Liberdade',    'São Paulo',      'SP', '01503000');


-- =========================================================
-- 3. AUTORES
-- =========================================================

INSERT INTO autores
    (id, nome)
VALUES
    (1, 'Machado de Assis'),
    (2, 'Clarice Lispector'),
    (3, 'George Orwell'),
    (4, 'J. K. Rowling'),
    (5, 'Jorge Amado'),
    (6, 'Paulo Coelho'),
    (7, 'Stephen King'),
    (8, 'Agatha Christie'),
    (9, 'Yuval Noah Harari'),
    (10, 'Gabriel García Márquez');


-- =========================================================
-- 4. LIVROS
-- =========================================================

INSERT INTO livros
    (id, titulo, isbn, editora, genero, edicao, valor_unitario, num_paginas, idioma)
VALUES
    (1,  'Dom Casmurro',                    '978000000001', 'Editora Clássicos', 'Romance',     1, 39.90, 256, 'Português'),
    (2,  'Memórias Póstumas de Brás Cubas', '978000000002', 'Editora Clássicos', 'Romance',     2, 42.90, 288, 'Português'),
    (3,  'A Hora da Estrela',               '978000000003', 'Editora Letras',    'Romance',     1, 35.90, 96,  'Português'),
    (4,  '1984',                             '978000000004', 'Editora Horizonte', 'Distopia',    3, 49.90, 328, 'Português'),
    (5,  'A Revolução dos Bichos',          '978000000005', 'Editora Horizonte', 'Política',    2, 34.90, 152, 'Português'),
    (6,  'Harry Potter e a Pedra Filosofal','978000000006', 'Editora Magia',     'Fantasia',    5, 59.90, 264, 'Português'),
    (7,  'Capitães da Areia',               '978000000007', 'Editora Brasil',    'Romance',     4, 44.90, 280, 'Português'),
    (8,  'O Alquimista',                    '978000000008', 'Editora Caminhos',  'Ficção',      7, 39.90, 208, 'Português'),
    (9,  'It: A Coisa',                     '978000000009', 'Editora Sombria',   'Terror',      1, 69.90, 1104,'Português'),
    (10, 'Assassinato no Expresso Oriente', '978000000010', 'Editora Mistério',  'Suspense',    2, 45.90, 256, 'Português'),
    (11, 'Sapiens',                          '978000000011', 'Editora História',  'História',    1, 64.90, 464, 'Português'),
    (12, 'Cem Anos de Solidão',              '978000000012', 'Editora América',   'Romance',     3, 54.90, 448, 'Português');


-- =========================================================
-- 5. RELAÇÃO LIVRO ↔ AUTOR
-- =========================================================

INSERT INTO livro_autor
    (livro_id, autor_id)
VALUES
    (1,  1),
    (2,  1),
    (3,  2),
    (4,  3),
    (5,  3),
    (6,  4),
    (7,  5),
    (8,  6),
    (9,  7),
    (10, 8),
    (11, 9),
    (12, 10);


-- =========================================================
-- 6. PEDIDOS
-- 25 PEDIDOS
-- =========================================================

INSERT INTO pedidos
    (id, cliente_id, email, data_criacao, data_atualizacao,
     data_previsao_entrega, status)
VALUES
    (1,  1,  'joao.silva@email.com',
        '2026-07-01 09:15:00', '2026-07-02 10:00:00',
        '2026-07-07', 'entregue'),

    (2,  2,  'maria.oliveira@email.com',
        '2026-07-02 14:30:00', '2026-07-03 09:20:00',
        '2026-07-09', 'entregue'),

    (3,  3,  'carlos.santos@email.com',
        '2026-07-03 11:10:00', '2026-07-04 15:00:00',
        '2026-07-10', 'enviado'),

    (4,  4,  'ana.souza@email.com',
        '2026-07-04 16:45:00', '2026-07-05 08:30:00',
        '2026-07-11', 'enviado'),

    (5,  5,  'pedro.costa@email.com',
        '2026-07-05 10:20:00', '2026-07-05 10:20:00',
        '2026-07-12', 'em preparo'),

    (6,  6,  'juliana.lima@email.com',
        '2026-07-06 13:40:00', '2026-07-07 09:10:00',
        '2026-07-13', 'entregue'),

    (7,  7,  'lucas.almeida@email.com',
        '2026-07-07 17:25:00', '2026-07-08 11:30:00',
        '2026-07-14', 'enviado'),

    (8,  8,  'fernanda.rocha@email.com',
        '2026-07-08 08:50:00', '2026-07-08 08:50:00',
        '2026-07-15', 'em preparo'),

    (9,  9,  'rafael.martins@email.com',
        '2026-07-09 12:15:00', '2026-07-10 14:00:00',
        '2026-07-16', 'entregue'),

    (10, 10, 'camila.ferreira@email.com',
        '2026-07-10 15:30:00', '2026-07-11 10:20:00',
        '2026-07-17', 'enviado'),

    (11, 1,  'joao.silva@email.com',
        '2026-07-11 09:40:00', '2026-07-11 09:40:00',
        '2026-07-18', 'em preparo'),

    (12, 2,  'maria.oliveira@email.com',
        '2026-07-12 14:05:00', '2026-07-13 08:00:00',
        '2026-07-19', 'entregue'),

    (13, 3,  'carlos.santos@email.com',
        '2026-07-13 10:55:00', '2026-07-14 13:30:00',
        '2026-07-20', 'enviado'),

    (14, 4,  'ana.souza@email.com',
        '2026-07-14 18:10:00', '2026-07-15 09:00:00',
        '2026-07-21', 'em preparo'),

    (15, 5,  'pedro.costa@email.com',
        '2026-07-15 11:25:00', '2026-07-16 10:15:00',
        '2026-07-22', 'entregue'),

    (16, 6,  'juliana.lima@email.com',
        '2026-07-16 16:00:00', '2026-07-17 12:00:00',
        '2026-07-23', 'enviado'),

    (17, 7,  'lucas.almeida@email.com',
        '2026-07-17 09:30:00', '2026-07-17 09:30:00',
        '2026-07-24', 'em preparo'),

    (18, 8,  'fernanda.rocha@email.com',
        '2026-07-18 13:15:00', '2026-07-19 10:30:00',
        '2026-07-25', 'entregue'),

    (19, 9,  'rafael.martins@email.com',
        '2026-07-19 15:45:00', '2026-07-20 08:45:00',
        '2026-07-26', 'enviado'),

    (20, 10, 'camila.ferreira@email.com',
        '2026-07-20 10:10:00', '2026-07-20 10:10:00',
        '2026-07-27', 'em preparo'),

    (21, 1,  'joao.silva@email.com',
        '2026-07-21 14:35:00', '2026-07-22 09:30:00',
        '2026-07-28', 'entregue'),

    (22, 2,  'maria.oliveira@email.com',
        '2026-07-22 08:20:00', '2026-07-23 11:00:00',
        '2026-07-29', 'enviado'),

    (23, 3,  'carlos.santos@email.com',
        '2026-07-23 17:50:00', '2026-07-24 10:00:00',
        '2026-07-30', 'em preparo'),

    (24, 4,  'ana.souza@email.com',
        '2026-07-24 12:40:00', '2026-07-25 09:20:00',
        '2026-07-31', 'em preparo'),

    (25, 5,  'pedro.costa@email.com',
        '2026-07-25 16:15:00', '2026-07-26 14:10:00',
        '2026-08-01', 'em preparo');


-- =========================================================
-- 7. ITENS DOS PEDIDOS
-- =========================================================

INSERT INTO item_pedido
    (pedido_id, livro_id, quantidade, subtotal)
VALUES

    -- Pedido 1
    (1,  1,  1, 39.90),
    (1,  4,  2, 99.80),

    -- Pedido 2
    (2,  3,  1, 35.90),
    (2,  6,  1, 59.90),

    -- Pedido 3
    (3,  8,  2, 79.80),

    -- Pedido 4
    (4,  7,  1, 44.90),
    (4,  10, 1, 45.90),

    -- Pedido 5
    (5,  11, 1, 64.90),
    (5,  5,  1, 34.90),

    -- Pedido 6
    (6,  2,  1, 42.90),
    (6,  3,  2, 71.80),

    -- Pedido 7
    (7,  6,  2, 119.80),

    -- Pedido 8
    (8,  9,  1, 69.90),
    (8,  4,  1, 49.90),

    -- Pedido 9
    (9,  12, 1, 54.90),
    (9,  1,  1, 39.90),

    -- Pedido 10
    (10, 10, 2, 91.80),

    -- Pedido 11
    (11, 5,  1, 34.90),
    (11, 8,  1, 39.90),

    -- Pedido 12
    (12, 6,  1, 59.90),
    (12, 11, 1, 64.90),

    -- Pedido 13
    (13, 4,  1, 49.90),
    (13, 5,  2, 69.80),

    -- Pedido 14
    (14, 3,  1, 35.90),

    -- Pedido 15
    (15, 7,  2, 89.80),
    (15, 8,  1, 39.90),

    -- Pedido 16
    (16, 9,  1, 69.90),

    -- Pedido 17
    (17, 1,  2, 79.80),
    (17, 2,  1, 42.90),

    -- Pedido 18
    (18, 12, 1, 54.90),
    (18, 10, 1, 45.90),

    -- Pedido 19
    (19, 11, 2, 129.80),

    -- Pedido 20
    (20, 6,  1, 59.90),
    (20, 7,  1, 44.90),

    -- Pedido 21
    (21, 4,  2, 99.80),

    -- Pedido 22
    (22, 8,  1, 39.90),
    (22, 3,  1, 35.90),

    -- Pedido 23
    (23, 9,  1, 69.90),
    (23, 12, 1, 54.90),

    -- Pedido 24
    (24, 1,  1, 39.90),
    (24, 5,  1, 34.90),
    (24, 10, 1, 45.90),

    -- Pedido 25
    (25, 11, 1, 64.90),
    (25, 6,  2, 119.80);