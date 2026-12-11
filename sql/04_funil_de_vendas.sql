-- 04 — Funil de vendas: do pedido à entrega
-- Pergunta: em cada etapa do pedido, quantos ficam pelo caminho?
-- Técnicas: agregação por status, cálculo de conversão sobre o total
WITH etapas AS (
    SELECT
        order_status AS etapa,
        COUNT(*) AS pedidos
    FROM olist_orders_dataset
    GROUP BY order_status
),
total AS (
    SELECT COUNT(*) AS total_pedidos FROM olist_orders_dataset
)
SELECT
    e.etapa,
    e.pedidos,
    ROUND(100.0 * e.pedidos / t.total_pedidos, 2) AS pct_do_total
FROM etapas e, total t
ORDER BY e.pedidos DESC;
