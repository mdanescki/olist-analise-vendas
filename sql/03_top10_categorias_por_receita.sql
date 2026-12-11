-- 03 — Top 10 categorias por receita
-- Pergunta: quais categorias de produto geram mais receita?
-- Técnicas: JOIN, GROUP BY, ORDER BY, LIMIT, tradução da categoria
SELECT
    COALESCE(t.product_category_name_english, pr.product_category_name, 'sem categoria') AS categoria,
    COUNT(DISTINCT oi.order_id) AS total_pedidos,
    ROUND(SUM(oi.price), 2) AS receita_total
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON o.order_id = oi.order_id
JOIN olist_products_dataset pr
    ON pr.product_id = oi.product_id
LEFT JOIN product_category_name_translation t
    ON t.product_category_name = pr.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY categoria
ORDER BY receita_total DESC
LIMIT 10;
