-- Consulta 1: mostra informações sobre pedidos realizados pelos clientes
SELECT 
	p.nome_cliente,
	pe.id_pedido,
	e.titulo_evento,
    l.nome_lote,
    ip.quantidade_item_pedido,
    ip.preco_unitario_item
FROM participante p
INNER JOIN pedido pe 
	ON p.id_cliente = pe.id_cliente
INNER JOIN item_pedido ip
	ON pe.id_pedido = ip.id_pedido
INNER JOIN lote l
	ON ip.id_lote = l.id_lote
INNER JOIN evento e
	ON l.id_evento = e.id_evento;
    
    
-- Consulta 2: mostra quantos ingressos foram vendidos por evento
SELECT 
	e.titulo_evento,
    SUM(ip.quantidade_item_pedido) AS total_ingressos_vendidos 
FROM evento e 
INNER JOIN lote l 
	ON e.id_evento = l.id_evento 
INNER JOIN item_pedido ip
	ON l.id_lote = ip.id_lote 
GROUP BY e.titulo_evento;


-- Consulta 3: mostra quantos eventos cada organizador cadastrou
SELECT 
	o.nome_organizador,
    COUNT(e.id_evento) AS total_eventos
FROM organizador o
INNER JOIN evento e 
	ON o.id_organizador = e.id_organizador 
GROUP BY o.nome_organizador;


-- Consulta 4: participantes sem pedido
SELECT 
	p.nome_cliente,
    pe.id_pedido
FROM participante p
LEFT JOIN pedido pe
	ON p.id_cliente = pe.id_cliente 
WHERE pe.id_pedido IS NULL;

-- Consulta 5: mostra pedidos feitos em uma data específica 
SELECT 
	id_pedido,
    valor_total_pedido,
    
fn_calcular_taxa_servico (valor_total_pedido) AS taxa_servico
FROM pedido
WHERE data_hora_pedido >= '2026-12-01'
ORDER BY valor_total_pedido;
