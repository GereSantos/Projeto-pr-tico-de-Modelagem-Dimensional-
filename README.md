
# Star Schema Sales

Projeto prático desenvolvido para aplicar conceitos de modelagem dimensional utilizando MySQL e SQL.

A ideia foi construir uma estrutura de dados de vendas que permita organizar informações de clientes, produtos, lojas e datas, facilitando consultas e análises.

## Sobre o projeto

O cenário representa uma empresa fictícia que precisa organizar seus dados de vendas para entender melhor seu faturamento e acompanhar o desempenho comercial.

Para isso, foi utilizado o modelo Star Schema, com uma tabela fato central conectada a quatro dimensões.

## Modelagem de dados

<img width="1221" height="640" alt="star_schema" src="https://github.com/user-attachments/assets/a06947bc-2788-41c3-9c79-15223f207263" />

O modelo é composto por cinco tabelas

- Fato_Vendas registra os itens vendidos, quantidades e valores.
- Dim_Cliente armazena informações dos clientes.
- Dim_Produto reúne os dados dos produtos.
- Dim_Data organiza as informações de calendário.
- Dim_Loja contém informações das lojas.

### Granularidade

Cada registro da tabela Fato_Vendas representa um item de produto vendido dentro de um pedido.

Por isso, um mesmo pedido pode aparecer em mais de uma linha quando possui produtos diferentes.

## Histórico de clientes — SCD Tipo 2

Também foi implementado o conceito de Slowly Changing Dimension (SCD) Tipo 2 na dimensão de clientes.

O objetivo é preservar o histórico de alterações cadastrais.

Como exemplo, foi simulada a mudança de cidade de um cliente. Em vez de substituir a informação anterior, o registro antigo foi encerrado e uma nova versão foi criada.

Dessa forma, é possível consultar informações históricas sem perder os dados anteriores.

## Consultas analíticas

Foram desenvolvidas consultas SQL para explorar os dados e responder algumas peSrguntas sobre o cenário

- Qual foi o faturamento total
- Quais produtos geraram mais receita
- Quais clientes tiveram maior faturamento
- Como as vendas se distribuíram ao longo dos meses
- Qual loja apresentou o maior faturamento

Nas consultas, foram utilizados recursos como

- JOIN
- SUM()
- GROUP BY
- ORDER BY

## Tecnologias utilizadas

- MySQL
- SQL
- dbdiagram.io

## Estrutura do projeto

```text
Projeto Star-Schema-Sales
│
├── star_schema_sales.sql
├── consultas_analiticas.sql
├── README.md
│
└── images
    └── star_schema.png
```

## Como executar

1. Tenha o MySQL instalado.
2. Abra o arquivo `star_schema_sales.sql`.
3. Execute o script em um banco novo para criar as tabelas e inserir os dados.
4. Abra o arquivo `consultas_analiticas.sql`.
5. Execute as consultas para explorar os resultados.

Observação o script principal deve ser executado uma única vez em uma base limpa, pois contém comandos de criação de tabelas e inserção de dados.

## Aprendizados

Durante o desenvolvimento, pratiquei conceitos de modelagem dimensional, relacionamentos entre tabelas, chaves primárias e estrangeiras, consultas SQL e controle de histórico com SCD Tipo 2.

Foi uma oportunidade de colocar esses conceitos em prática e entender melhor como estruturar dados para facilitar análises e apoiar decisões.
