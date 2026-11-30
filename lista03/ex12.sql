SELECT p.nome, p.preco, c.nome AS nome_categoria
FROM Produto AS p
INNER JOIN Categoria AS c ON p.id_categoria = c.id_categoria
WHERE p.preco > (
    SELECT AVG(p2.preco)
    FROM Produto AS p2
    WHERE p2.id_categoria = p.id_categoria
)
ORDER BY c.nome ASC, p.preco DESC;
