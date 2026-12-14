CREATE FUNCTION fn_valida_preco()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.preco < OLD.preco / 2 THEN
        RAISE EXCEPTION 'O novo preco nao pode ser menor que metade do preco original.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
