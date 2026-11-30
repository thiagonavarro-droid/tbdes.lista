SELECT nome, preco
FROM Produto
WHERE preco > (SELECT AVG(preco) FROM Produto)
ORDER BY preco DESC, nome ASC;
