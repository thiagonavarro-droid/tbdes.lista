SELECT p.nome AS nome_produto, c.nome AS nome_categoria, p.preco
FROM Produto AS p
INNER JOIN Categoria AS c ON p.id_categoria = c.id_categoria
ORDER BY c.nome ASC, p.nome ASC;
