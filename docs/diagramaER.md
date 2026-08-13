# Diagrama ER

```mermaid

erDiagram
    clientes ||--o{ pedidos : realiza
    clientes ||--o{ enderecos : possui
    pedidos ||--|{ item_pedido : contêm
    livros ||--o{ item_pedido : inclui
    autores ||--|{ livro_autor : escreve
    livros ||--o{ livro_autor: possui

    clientes {
        int         id
        varchar     nome
        varchar     email
        varchar     senha_hash
        varchar     cpf
        varchar     endereco
        varchar     telefone
    }
    enderecos {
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
    pedidos {
        int         id
        int         cliente_id
        date        data_criacao
        date        data_previsao_entrega
        varchar     status
    }
    livros {
        int         id
        varchar     titulo
        varchar     isbn
        varchar     autor
        varchar     editora
        varchar     genero
        int         edicao
        decimal     valor_unitario
        int         num_paginas
        varchar     idioma
    }
    item_pedido {
        int         pedido_id
        int         livro_id
        int         quantidade
        decimal     subtotal
    }
    autores {
        int         id
        varchar     nome
    }
    livro_autor {
        int         livro_id
        int         autor_id
    }
```
