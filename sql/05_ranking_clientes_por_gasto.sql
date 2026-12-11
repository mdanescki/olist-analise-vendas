-- 05 — Ranking de clientes por gasto (função de janela)
-- Pergunta: quem são os 20 clientes que mais gastaram?
-- Técnicas: JOIN, GROUP BY, função de janela RANK()
WITH gasto_cliente AS (
    SELECT
        c.customer_unique_id AS cliente,
        c.customer_state AS estado,
        COUNT(DISTINCT o.order_id) AS total_pedidos,
        ROUND(SUM(p.payment_value), 2) AS total_gasto
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c
        ON c.customer_id = o.customer_id
    JOIN olist_order_payments_dataset p
        ON p.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id, c.customer_state
)
SELECT
    RANK() OVER (ORDER BY total_gasto DESC) AS posicao,
    cliente,
    estado,
    total_pedidos,
    total_gasto
FROM gasto_cliente
ORDER BY posicao
LIMIT 20;
