# Diagrama ER

```mermaid

erDiagram
    Clientes ||--o{ Pedidos : realiza
    Clientes ||--o{ Enderecos : possui
    Pedidos ||--|{ Item_Pedido : contêm
    Produtos ||--o{ Item_Pedido : incluido_em
    Autores ||--|{ Livro_Autor : escreve
    Produtos ||--o{ Livro_Autor: escrito_por

    Clientes {
        int         id
        varchar     nome
        varchar     email
        varchar     senha_hash
        varchar     cpf
        varchar     telefone
    }
    Enderecos {
        int         id
        int         cliente_id
        varchar     logradouro
        int         numero
        varchar     bairro
        varchar     cidade
        varchar     uf
        varchar     tipo
        varchar     cep
    }
    Pedidos {
        int         id
        int         cliente_id
        date        data_criacao
        date        data_previsao_entrega
        varchar     status
    }
    Produtos {
        int         id
        varchar     titulo
        varchar     isbn
        varchar     editora
        varchar     genero
        int         edicao
        decimal     valor_unitario
        int         num_paginas
        varchar     idioma
    }
    Item_Pedido {
        int         pedido_id
        int         livro_id
        int         quantidade
        decimal     subtotal
    }
    Autores {
        int         id
        varchar     nome
    }
    Livro_Autor {
        int         livro_id
        int         autor_id
    }
```
