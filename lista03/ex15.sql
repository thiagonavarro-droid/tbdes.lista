SELECT p.id_produto, p.nome
FROM Produto AS p
WHERE p.id_categoria = 1
  AND NOT EXISTS (
      SELECT 1
      FROM ItemPedido AS i
      WHERE i.id_produto = p.id_produto
  )
ORDER BY p.id_produto ASC;
