SELECT i.id_pedido, p.nome, i.quantidade, i.preco_unitario,
       i.quantidade * i.preco_unitario AS subtotal
FROM ItemPedido AS i
INNER JOIN Produto AS p ON i.id_produto = p.id_produto
ORDER BY i.id_pedido ASC, p.nome ASC;
