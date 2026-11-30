SELECT c.nome, c.email 
FROM Cliente AS c
WHERE EXISTS (
    SELECT 1 
    FROM Pedido AS p
    WHERE p.id_cliente = c.id_cliente AND p.status = 'Pago'
)
ORDER BY c.nome ASC;
