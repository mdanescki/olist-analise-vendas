# Análise de vendas do e-commerce Olist — projeto de estudo em SQL

Sou a Monize, pedagoga em transição para tecnologia. Este é um **projeto de estudo**: usei a base pública da Olist para aprender SQL na prática, respondendo perguntas reais de um e-commerce brasileiro.

## A ideia, do meu jeito

A base é como uma lojinha gigante que anotou tudo em 6 cadernos: pedidos, itens, pagamentos, clientes, produtos e tradução de categorias. Sozinho, nenhum caderno conta a história inteira — o SQL junta as páginas certas pelo número do pedido, igual número de comanda.

São **99.441 pedidos reais, de 2016 a 2018**. Com os cadernos juntados, fiz 5 perguntas:

1. **Quanto vendeu por mês, em cada estado?** (`sql/01_vendas_por_mes_e_estado.sql`)
2. **Qual o ticket médio e quantas entregas chegam no prazo?** (`sql/02_ticket_medio_e_entrega_no_prazo.sql`) — aqui aprendi o cuidado de somar primeiro os pagamentos de cada pedido (um pedido pode ser pago em dois cartões) e só depois tirar a média, senão o mesmo pedido contaria duas vezes.
3. **Quais categorias faturam mais?** (`sql/03_top10_categorias_por_receita.sql`)
4. **De cada 100 pedidos, quantos chegam?** (`sql/04_funil_de_vendas.sql`)
5. **Quem são os maiores clientes?** (`sql/05_ranking_clientes_por_gasto.sql`) — usando função de janela (`RANK()`).

## O que encontrei

- **Ticket médio de R$ 159,86** sobre 96.477 pedidos entregues
- **91,89% das entregas dentro do prazo** estimado
- Categoria que mais fatura: **beleza e saúde (health_beauty), R$ 1,23 milhão** — fatura mais que cama/mesa/banho mesmo com menos pedidos, ou seja, itens mais caros
- **97,02% dos pedidos foram entregues**; cancelados, só 0,63%
- Maior cliente: **R$ 13.664,08 em um único pedido** (RJ)

Os resultados completos estão em [`resultados.md`](resultados.md).

## O que pratiquei

- Junção de tabelas (`JOIN` e `LEFT JOIN`) pelas chaves do pedido, cliente e produto
- Agregação com `GROUP BY`, `SUM`, `COUNT(DISTINCT)` e média sem duplicar pedidos
- CTE para montar uma tabela temporária antes de agregar
- `CASE WHEN` para calcular percentual de entregas no prazo
- Função de janela `RANK()` para ranking de clientes
- Cuidado com a diferença entre `customer_id` e `customer_unique_id` (a mesma pessoa pode ter vários códigos)

## Fonte dos dados

Brazilian E-Commerce Public Dataset by Olist, no Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Próximos passos

- [ ] Dashboard em Power BI com os resultados
- [ ] Novas perguntas: recompra, tempo médio de entrega por estado, avaliações
