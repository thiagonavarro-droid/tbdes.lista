CREATE TRIGGER trg_audita_status
AFTER UPDATE ON Pedido
FOR EACH ROW
EXECUTE FUNCTION fn_audita_pedido();
