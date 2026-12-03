CREATE OR REPLACE VIEW vw_resumo_financeiro_eventos AS
SELECT 
	e.id_evento,
    e.titulo_evento,
    o.nome_organizador,
    SUM(ip.quantidade_item_pedido) AS total_ingressos_vendidos,
    SUM(ip.quantidade_item_pedido * ip.preco_unitario_item * (1 + ped.taxa_servico_pedido)) AS receita_bruta,
    SUM(ip.quantidade_item_pedido * ip.preco_unitario_item) AS receita_liquida
FROM evento e
INNER JOIN organizador o ON o.id_organizador = e.id_organizador
INNER JOIN lote l ON l.id_evento = e.id_evento
INNER JOIN item_pedido ip ON ip.id_lote = l.id_lote
INNER JOIN pedido ped ON ped.id_pedido = ip.id_pedido
WHERE ped.status_pedido = 'Pago'
GROUP BY e.id_evento, e.titulo_evento, o.nome_organizador;

SELECT * FROM vw_resumo_financeiro_eventos;

CREATE OR REPLACE VIEW vw_detalhe_ingressos_participante AS
SELECT
	p.nome_cliente,
    p.cpf_cliente,
    p.email_cliente,
    e.titulo_evento,
    e.descricao_evento,
    e.categoria_evento,
    e.data_hora_inicio_evento,
    e.data_hora_termino_evento,
	e.status_evento,
    l.nome_lote,
    l.preco_unitario_ingresso,
    l.quantidade_total_lote,
    l.quantidade_disponivel_lote,
    l.data_inicio_venda,
    l.data_fim_venda,
    l.validade_venda,
    ped.status_pedido
FROM participante p
INNER JOIN pedido ped ON ped.id_cliente = p.id_cliente
INNER JOIN item_pedido ip ON ip.id_pedido = ped.id_pedido
INNER JOIN lote l ON l.id_lote = ip.id_lote
INNER JOIN evento e ON e.id_evento = l.id_evento;

SELECT * FROM vw_detalhe_ingressos_participante; 

DELIMITER //
CREATE FUNCTION fn_calcular_taxa_servico (valor_base DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN 
	DECLARE taxa DECIMAL(10,2);
    IF valor_base <= 200 THEN
		SET taxa = valor_base * 0.10;
	ELSE
		SET taxa = valor_base * 0.08;
	END IF;
    RETURN taxa;
END//
DELIMITER ;

SELECT fn_calcular_taxa_servico(100);

DELIMITER //
CREATE FUNCTION fn_lotacao_percentual_evento (p_id_evento INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN 
	DECLARE vendidos INT;
    DECLARE capacidade INT;
    SELECT SUM(quantidade_total_lote - quantidade_disponivel_lote)
	INTO vendidos 
    FROM lote
    WHERE id_evento = p_id_evento;
    
    SELECT lo.capacidade_maxima_local
    INTO capacidade
    FROM evento e
    INNER JOIN local_evento lo ON lo.id_local = e.id_local
    WHERE e.id_evento = p_id_evento;
    
	RETURN vendidos * 100 / capacidade;
END//
DELIMITER ;

SELECT fn_lotacao_percentual_evento(1);

DELIMITER //
CREATE PROCEDURE sp_registrar_item_pedido(
	IN p_id_pedido INT,
    IN p_id_lote INT,
    IN p_quantidade INT
)
BEGIN
	DECLARE v_preco DECIMAL(10,2);
    DECLARE v_disponivel INT;
    DECLARE v_inicio DATETIME;
    DECLARE v_fim DATETIME;
	
    SELECT preco_unitario_ingresso, quantidade_disponivel_lote, data_inicio_venda, data_fim_venda
		INTO v_preco, v_disponivel, v_inicio, v_fim
        FROM lote
        WHERE id_lote = p_id_lote;
        
	IF NOW() < v_inicio OR NOW() > v_fim THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lote fora do prazo de venda';
	END IF;
    
    IF p_quantidade > v_disponivel THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantidade indisponível no lote';
	END IF;
        
	INSERT INTO item_pedido (id_pedido, id_lote, quantidade_item_pedido, preco_unitario_item)
		VALUES (p_id_pedido, p_id_lote, p_quantidade, v_preco);
        
	UPDATE pedido
    SET valor_total_pedido = valor_total_pedido + (p_quantidade * v_preco)
    WHERE id_pedido = p_id_pedido;
        
END//
DELIMITER ;

CALL sp_registrar_item_pedido (1, 9, 2);

DELIMITER //
CREATE PROCEDURE sp_cancelar_pedido(
	IN p_id_pedido INT 
)
BEGIN 
	UPDATE lote l
    INNER JOIN item_pedido ip ON ip.id_lote = l.id_lote
	SET l.quantidade_disponivel_lote = l.quantidade_disponivel_lote + ip.quantidade_item_pedido
    WHERE ip.id_pedido = p_id_pedido;
    
    UPDATE pedido 
    SET status_pedido = 'Cancelado'
    WHERE id_pedido = p_id_pedido;
END//
DELIMITER ; 

CALL sp_cancelar_pedido(1);

DELIMITER //
CREATE TRIGGER trg_atualizar_estoque_apos_venda
AFTER INSERT ON item_pedido
FOR EACH ROW 
BEGIN 
	UPDATE lote 
    SET quantidade_disponivel_lote = quantidade_disponivel_lote - NEW.quantidade_item_pedido
    WHERE id_lote = NEW.id_lote;
END//
DELIMITER ;

INSERT INTO item_pedido (id_pedido, id_lote, quantidade_item_pedido, preco_unitario_item)
VALUES
(1, 9, 2, 1200.00);

SELECT quantidade_disponivel_lote FROM lote WHERE id_lote = 9; 

DELIMITER //
CREATE TRIGGER trg_auditoria_preco_lote
AFTER UPDATE ON lote
FOR EACH ROW 
BEGIN
		IF OLD.preco_unitario_ingresso <> NEW.preco_unitario_ingresso THEN
			INSERT INTO log_alteracao_preco (id_lote, usuario_alteracao, data_hora_alteracao, valor_antigo_alteracao, valor_novo_alteracao)
            VALUES
            (NEW.id_lote, USER(), NOW(), OLD.preco_unitario_ingresso, NEW.preco_unitario_ingresso);
		END IF;
END//
DELIMITER ;

UPDATE lote
SET preco_unitario_ingresso = 1300.00
WHERE id_lote = 9;

SELECT * FROM log_alteracao_preco;