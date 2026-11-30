SELECT c.nome, p.id_pedido, pr.nome, i.quantidade,
       i.quantidade * i.preco_unitario AS subtotal
FROM Cliente AS c
INNER JOIN Pedido AS p ON c.id_cliente = p.id_cliente
INNER JOIN ItemPedido AS i ON p.id_pedido = i.id_pedido
INNER JOIN Produto AS pr ON i.id_produto = pr.id_produto
WHERE p.status = 'Enviado'
ORDER BY p.id_pedido ASC, pr.nome ASC;
