# Diagrama ER

```mermaid

erDiagram
    clientes ||--o{ pedidos : realiza
    pedidos ||--|{ item_pedido : contêm
    produtos ||--o{ item_pedido : inclui


    clientes {
        int         id
        varchar     nome
        varchar     email
        varchar     senha_hash
        varchar     cpf
        varchar     endereco
        varchar     telefone
    }
    pedidos {
        int         id
        int         cliente_id
        date        data_criacao
        date        data_previsao_entrega
        varchar     status
    }
    produtos {
        int         id
        varchar     titulo
        varchar     isbn
        varchar     autor
        varchar     editora
        varchar     genero
        decimal     valor_unitario
        int         num_paginas
        varchar     idioma
    }
    item_pedido {
        int         pedido_id
        int         produto_id
        int         quantidade
        decimal     subtotal
    }
```