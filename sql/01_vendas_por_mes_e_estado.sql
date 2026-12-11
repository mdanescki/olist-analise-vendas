-- 01 — Vendas por mês e por estado
-- Pergunta: quanto a loja vendeu por mês, em cada estado?
-- Técnicas: JOIN, agregação (SUM/COUNT), GROUP BY, filtro de status
SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS mes,
    c.customer_state AS estado,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    ROUND(SUM(oi.price), 2) AS receita_total
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY mes, estado
ORDER BY mes, receita_total DESC;
