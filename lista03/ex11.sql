SELECT nome, preco
FROM Produto
WHERE preco > ALL (
    SELECT preco
    FROM Produto
    WHERE id_categoria = 1
)
ORDER BY preco ASC, nome ASC;
