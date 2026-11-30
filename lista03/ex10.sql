SELECT p.nome, p.preco
FROM Produto AS p
WHERE EXISTS (
    SELECT 1
    FROM ItemPedido AS i
    WHERE i.id_produto = p.id_produto
)
ORDER BY p.nome ASC;
