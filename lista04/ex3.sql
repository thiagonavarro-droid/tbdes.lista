CREATE FUNCTION fn_calcula_desconto(valor NUMERIC, taxa NUMERIC)
RETURNS NUMERIC AS $$
BEGIN
    RETURN valor * (1 - taxa);
END;
$$ LANGUAGE plpgsql;
