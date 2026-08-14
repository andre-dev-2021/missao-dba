# Diagrama ER

```mermaid

erDiagram
    Cliente ||--o{ Pedido : realiza
    Cliente ||--o{ Endereco : possui
    Pedido ||--|{ Item_Pedido : contêm
    Produto ||--o{ Item_Pedido : incluido_em
    Autor ||--|{ Livro_Autor : escreve
    Produto ||--o{ Livro_Autor: escrito_por

    Cliente {
        int         id
        varchar     nome
        varchar     email
        varchar     senha_hash
        varchar     cpf
        varchar     telefone
    }
    Endereco {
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
    Pedido {
        int         id
        int         cliente_id
        date        data_criacao
        date        data_previsao_entrega
        varchar     status
    }
    Produto {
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
    Autor {
        int         id
        varchar     nome
    }
    Livro_Autor {
        int         livro_id
        int         autor_id
    }
```
