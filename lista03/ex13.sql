WITH totais AS (
    SELECT id_pedido, SUM(quantidade * preco_unitario) AS valor_total
    FROM ItemPedido
    GROUP BY id_pedido
)
SELECT id_pedido, valor_total
FROM totais
WHERE valor_total > (SELECT AVG(valor_total) FROM totais)
ORDER BY valor_total DESC, id_pedido ASC;
