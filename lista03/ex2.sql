SELECT c.nome, p.data_pedido, p.status
FROM Pedido AS p
INNER JOIN Cliente AS c ON p.id_cliente = c.id_cliente
ORDER BY p.data_pedido DESC, c.nome ASC;
