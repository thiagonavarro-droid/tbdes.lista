CREATE FUNCTION fn_audita_pedido()
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO log_auditoria
            (id_pedido, status_antigo, status_novo, data_alteracao)
        VALUES
            (NEW.id_pedido, OLD.status, NEW.status, NOW());
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
