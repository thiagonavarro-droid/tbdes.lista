CREATE VIEW vw_pedidos_recentes AS
SELECT Pedido.id_pedido, Cliente.nome, Pedido.status
FROM Pedido
JOIN Cliente ON Pedido.id_cliente = Cliente.id_cliente
WHERE Pedido.status <> 'Cancelado';
