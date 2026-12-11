-- 02 — Ticket médio e taxa de entrega no prazo
-- Pergunta: qual o valor médio por pedido e quantos % chegam até a data estimada?
-- Técnicas: CTE, JOIN, agregação, CASE WHEN
WITH pedido AS (
    SELECT
        o.order_id,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date,
        SUM(p.payment_value) AS valor_pedido
    FROM olist_orders_dataset o
    JOIN olist_order_payments_dataset p
        ON p.order_id = o.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
    GROUP BY o.order_id, o.order_delivered_customer_date, o.order_estimated_delivery_date
)
SELECT
    COUNT(*) AS total_pedidos_entregues,
    ROUND(AVG(valor_pedido), 2) AS ticket_medio,
    ROUND(100.0 * SUM(CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_entregas_no_prazo
FROM pedido;
