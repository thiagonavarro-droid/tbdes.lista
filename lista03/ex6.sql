SELECT barato.nome AS nome_barato, barato.preco AS preco_barato,
       caro.nome AS nome_caro, caro.preco AS preco_caro
FROM Produto AS barato
INNER JOIN Produto AS caro ON barato.id_categoria = caro.id_categoria
WHERE barato.preco < caro.preco
ORDER BY barato.preco ASC, caro.preco ASC;
