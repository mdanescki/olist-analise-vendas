## 01_vendas_por_mes_e_estado.sql
Colunas: mes, estado, total_pedidos, receita_total
Linhas: 556
Primeiras linhas:

('2016-09', 'SP', 1, 134.97)
('2016-10', 'SP', 94, 11911.06)
('2016-10', 'RJ', 40, 8217.28)
('2016-10', 'MG', 35, 4274.95)
('2016-10', 'RS', 17, 2523.55)

## 02_ticket_medio_e_entrega_no_prazo.sql
Colunas: total_pedidos_entregues, ticket_medio, pct_entregas_no_prazo
Linhas: 1
Primeiras linhas:

(96477, 159.86, 91.89)

## 03_top10_categorias_por_receita.sql
Colunas: categoria, total_pedidos, receita_total
Linhas: 10
Primeiras linhas:

('health_beauty', 8647, 1233131.72)
('watches_gifts', 5495, 1166176.98)
('bed_bath_table', 9272, 1023434.76)
('sports_leisure', 7530, 954852.55)
('computers_accessories', 6530, 888724.61)

## 04_funil_de_vendas.sql
Colunas: etapa, pedidos, pct_do_total
Linhas: 8
Primeiras linhas:

('delivered', 96478, 97.02)
('shipped', 1107, 1.11)
('canceled', 625, 0.63)
('unavailable', 609, 0.61)
('invoiced', 314, 0.32)

## 05_ranking_clientes_por_gasto.sql
Colunas: posicao, cliente, estado, total_pedidos, total_gasto
Linhas: 20
Primeiras linhas:

(1, '0a0a92112bd4c708ca5fde585afaa872', 'RJ', 1, 13664.08)
(2, 'da122df9eeddfedc1dc1f5349a1a690c', 'RJ', 2, 7571.63)
(3, '763c8b1c9c68a0229c42c9fc6f662b93', 'ES', 1, 7274.88)
(4, 'dc4802a71eae9be1dd28f5d788ceb526', 'MS', 1, 6929.31)
(5, '459bef486812aa25204be022145caa62', 'ES', 1, 6922.21)
