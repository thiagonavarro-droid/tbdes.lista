CREATE TRIGGER trg_protege_preco
BEFORE UPDATE ON Produto
FOR EACH ROW
EXECUTE FUNCTION fn_valida_preco();
