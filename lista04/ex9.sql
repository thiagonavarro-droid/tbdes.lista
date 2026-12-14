START TRANSACTION;

UPDATE Pedido
SET status = 'Pago'
WHERE id_pedido = 1;

UPDATE Pedido
SET data_pedido = CURRENT_DATE
WHERE id_pedido = 1;

COMMIT;
