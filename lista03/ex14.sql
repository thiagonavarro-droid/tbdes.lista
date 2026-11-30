SELECT 'Cliente' AS tipo, nome
FROM Cliente
WHERE email LIKE '%@gmail.com'
UNION
SELECT 'Produto' AS tipo, nome
FROM Produto
WHERE nome LIKE '____'
ORDER BY tipo ASC, nome ASC;
