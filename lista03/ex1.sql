SELECT p.nome, c.nome, p.preco
FROM Produto AS p
INNER JOIN Categoria AS c ON p.id_categoria = c.id_categoria
ORDER BY c.nome ASC, p.nome ASC;
