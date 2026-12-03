INSERT INTO organizador (nome_organizador, documento_organizador, tipo_pessoa, email_organizador, telefone_organizador)
VALUES
('Pedro', '98277461020', 'Física', 'pedroorganizador@gmail.com', '11997625382'),
('Fabricio', '09876543212345', 'Jurídica', 'fabricioorganizador@gmail.com', '11998765432'),
('Claudia', '98273645109', 'Física', 'claudiaorganizadora@gmail.com', '11918276354'),
('Lucas', '01972654123774', 'Jurídica', 'lucasorganizador@gmail.com', '11998271092'),
('Rafael', '91876524391027', 'Jurídica', 'rafaelorganizador@gmail.com', '11987654231'),
('Suzana', '91827364517', 'Física', 'suzanaorganizadora@gmail.com', '11998276513'),
('Roberta', '81762541329018', 'Jurídica', 'robertaorganizadora@gmail.com', '11981765413'),
('Carlos', '90187651423', 'Física', 'carlosorganizador@gmail.com', '11901828761'),
('Larissa', '26182736541901', 'Jurídica', 'larissaorganizadora@gmail.com', '11992716541'),
('Yuri', '51678901928', 'Física', 'yuriorganizador@gmail.com', '11927651435');

INSERT INTO local_evento (nome_local, capacidade_maxima_local, logradouro_local, numero_local, complemento_local, bairro_local, cidade_local, uf_local, cep_local)
VALUES
('Allianz Parque', 40000, 'Av. Francisco Matarazzo', 1705, NULL, 'Água Branca', 'São Paulo', 'SP', '05001200'),
('MorumBIS', 60000, 'Praça Roberto Gomes Pedrosa', 1, NULL, 'Morumbi', 'São Paulo', 'SP', '05653070'),
('Autódromo Interlagos', 60000, 'Avenida Senador Teotônio Vilela', 261, NULL, 'Interlagos', 'São Paulo', 'SP', '04801010'),
('Shopping Lar Center', 1500, 'Avenida Otto Baumgart', 500, NULL, 'Vila Guilherme', 'São Paulo', 'SP', '02049900'),
('MorumBIS', 60000, 'Praça Roberto Gomes Pedrosa', 1, NULL, 'Morumbi', 'São Paulo', 'SP', '05653070'),
('Parque Vila Lobos', 2525, 'Avenida Queiroz Filho', 1315, 'Bolsão B', 'Vila Hamburguesa', 'São Paulo', 'SP', '05317020'),
('Allianz Parque', 40000, 'Av. Francisco Matarazzo', 1705, NULL, 'Água Branca', 'São Paulo', 'SP', '05001200'),
('MorumBIS', 60000, 'Praça Roberto Gomes Pedrosa', 1, NULL, 'Morumbi', 'São Paulo', 'SP', '05653070'),
('Allianz Parque', 40000, 'Av. Francisco Matarazzo', 1705, NULL, 'Água Branca', 'São Paulo', 'SP', '05001200'),
('Autódromo Interlagos', 60000, 'Avenida Senador Teotônio Vilela', 261, NULL, 'Interlagos', 'São Paulo', 'SP', '04801010');

INSERT INTO evento (id_organizador, id_local, titulo_evento, descricao_evento, categoria_evento, data_hora_inicio_evento, data_hora_termino_evento, status_evento)
VALUES
(1, 1, 'Taylor Swift – The Eras Tour', 'Turnê mundial Taylor Swift', 'Show', '2023-12-10 20:00:00', '2023-12-10 21:30:00', 'Encerrado'),
(2, 2, 'Bruno Mars – Live in Brazil', 'Turnê mundial Bruno Mars', 'Show', '2024-10-08 18:00:00', '2024-10-08 21:00:00', 'Encerrado'),
(3, 3, 'Fórmula 1 – GP São Paulo', 'Corrida de carros esportivos', 'Esporte', '2027-11-23 15:00:00', '2027-11-23 17:00:00', 'Agendado'),
(4, 4, 'Exposição Van Gogh Live', 'Exposição de obras de arte', 'Exposição', '2026-12-01 10:00:00', '2027-12-01 22:00:00', 'Em andamento'),
(5, 2, 'Harry Styles – Together Together', 'Turnê mundial Harry Styles', 'Show', '2026-03-21 19:00:00', '2026-03-21 21:00:00', 'Cancelado'),
(6, 6,'Cirque du Soleil', 'Espetáculo circense', 'Circo', '2026-07-12 13:00:00', '2026-12-05 22:00:00', 'Em andamento'),
(7, 1, 'Enhypen – World Tour Blood Saga', 'Turnê mundial Enhypen', 'Show', '2027-02-14 19:30:00', '2027-02-14 21:30:00', 'Agendado'),
(8, 2, 'BTS – World Tour Arirang', 'Turnê mundial BTS', 'Show', '2026-10-30 20:00:00', '2026-10-30 22:00:00', 'Encerrado'),
(9, 1, 'Justin Bieber – Justice World Tour', 'Turnê mundial Justin Bieber', 'Show', '2022-09-21 22:00:00', '2022-09-21 23:00:00', 'Cancelado'),
(10, 3, 'Lollapalooza Brasil 2027', 'Festival de música', 'Festival', '2027-03-17 11:00:00', '2027-03-20 23:00:00', DEFAULT);

INSERT INTO lote (id_evento, nome_lote, preco_unitario_ingresso, quantidade_total_lote, quantidade_disponivel_lote, data_inicio_venda, data_fim_venda, validade_venda)
VALUES
(1, 'Pista', 600.00, 25000, 0, '2023-04-20 12:00:00', '2023-12-09 23:59:00', '2023-12-10 21:30:00'),
(1, 'Cadeira', 400.00, 10000, 0, '2023-04-20 12:00:00', '2023-12-09 23:59:00', '2023-12-10 21:30:00'),
(1, 'VIP', 1500.00, 5000, 0, '2023-04-20 12:00:00', '2023-12-09 23:59:00', '2023-12-10 21:30:00'),
(2, 'Pista', 650.00, 12000, 0, '2024-05-25 11:00:00', '2024-10-7 23:59:00', '2024-10-8 21:00:00'),
(2, 'Pista Premium', 700.00, 12000, 0, '2024-05-25 11:00:00', '2024-10-7 23:59:00', '2024-10-8 21:00:00'),
(2, 'VIP', 1200.00, 12000, 0, '2024-05-25 11:00:00', '2024-10-7 23:59:00', '2024-10-8 21:00:00'),
(2, 'Arquibancada', 300.00, 12000, 0, '2024-05-25 11:00:00', '2024-10-7 23:59:00', '2024-10-8 21:00:00'),
(2, 'Camarote', 3000.00, 12000, 0, '2024-05-25 11:00:00', '2024-10-7 23:59:00', '2024-10-8 21:00:00'),
(3, 'Setor A', 1200.00, 20000, 300, '2026-11-23 10:00:00', '2027-11-22 23:59:00', '2027-11-23 17:00:00'),
(3, 'Setor B', 1500.00, 20000, 700, '2026-11-23 10:00:00', '2027-11-22 23:59:00', '2027-11-23 17:00:00'),
(3, 'Setor C', 1800.00, 20000, 1000, '2026-11-23 10:00:00', '2027-11-22 23:59:00', '2027-11-23 17:00:00'),
(4, 'Lote 1', 50.00, 500, 0, '2026-10-01 12:00:00', '2026-11-30 23:59:00', '2027-12-01 22:00:00'),
(4, 'Lote 2', 70.00, 500, 0, '2026-10-01 12:00:00', '2026-11-30 23:59:00', '2027-12-01 22:00:00'),
(4, 'Lote 3', 90.00, 500, 100, '2026-10-01 12:00:00', '2026-11-30 23:59:00', '2027-12-01 22:00:00'),
(5, 'Pista', 900.00, 20000, 0, '2025-09-13 11:00:00', '2026-03-20 23:59:00', '2026-03-21 21:00:00'),
(5, 'VIP', 1400.00, 20000, 0, '2025-09-13 11:00:00', '2026-03-20 23:59:00', '2026-03-21 21:00:00'),
(5, 'Arquibancada', 300.00, 20000, 0, '2025-09-13 11:00:00', '2026-03-20 23:59:00', '2026-03-21 21:00:00'),
(6, 'Lote 1', 100.00, 505, 0, '2026-05-12 12:00:00', '2026-07-11 23:59:00', '2026-12-05'),
(6, 'Lote 2', 120.00, 505, 0, '2026-05-12 12:00:00', '2026-07-11 23:59:00', '2026-12-05'),
(6, 'Lote 3', 140.00, 505, 0, '2026-05-12 12:00:00', '2026-07-11 23:59:00', '2026-12-05'),
(6, 'Lote 4', 160.00, 505, 0, '2026-05-12 12:00:00', '2026-07-11 23:59:00', '2026-12-05'),
(6, 'Lote 5', 180.00, 505, 200, '2026-05-12 12:00:00', '2026-07-11 23:59:00', '2026-12-05'),
(7, 'VIP', 3000.00, 1000, 0, '2026-10-20 11:00:00', '2027-02-13 23:59:00', '2027-02-14 21:30:00'),
(7, 'Pista', 500.00, 20000, 0, '2026-10-20 11:00:00', '2027-02-13 23:59:00', '2027-02-14 21:30:00'),
(7, 'Cadeira inferior', 300.00, 10000, 30, '2026-10-20 11:00:00', '2027-02-13 23:59:00', '2027-02-14 21:30:00'),
(7, 'Cadeira superior', 250.00, 9000, 20, '2026-10-20 11:00:00', '2027-02-13 23:59:00', '2027-02-14 21:30:00'),
(8, 'VIP', 4000.00, 10000, 0, '2026-04-10 10:00:00', '2026-10-29 23:59:00', '2026-10-30'),
(8, 'Pista', 750.00, 25000, 0, '2026-04-10 10:00:00', '2026-10-29 23:59:00', '2026-10-30'),
(8, 'Arquibancada', 400.00, 25000, 0, '2026-04-10 10:00:00', '2026-10-29 23:59:00', '2026-10-30'),
(9, 'Pista', 500.00, 10000, 0, '2022-04-12 12:00:00', '2022-09-20 23:59:00', '2022-09-21 23:00:00'),
(9, 'Cadeira', 300.00, 10000, 0, '2022-04-12 12:00:00', '2022-09-20 23:59:00', '2022-09-21 23:00:00'),
(9, 'Camarote', 2000.00, 10000, 0, '2022-04-12 12:00:00', '2022-09-20 23:59:00', '2022-09-21 23:00:00'),
(9, 'Pista premium', 700.00, 10000, 0, '2022-04-12 12:00:00', '2022-09-20 23:59:00', '2022-09-21 23:00:00'),
(10, 'Lote 1', 700.00, 20000, 0, '2026-10-15 11:00:00', '2027-03-19 23:59:00', '2027-03-20 23:00:00'),
(10, 'Lote 2', 750.00, 20000, 0, '2026-10-15 11:00:00', '2027-03-19 23:59:00', '2027-03-20 23:00:00'),
(10, 'Lote 3', 800.00, 20000, 300, '2026-10-15 11:00:00', '2027-03-19 23:59:00', '2027-03-20 23:00:00');

INSERT INTO participante (nome_cliente, cpf_cliente, email_cliente)
VALUES
('Patricia', '97639273802', 'patricia@gmail.com'),
('Fabiano', '63579083617', 'fabiano@gmail.com'),
('Jeferson', '71524391827', 'jeferson@gmail.com'),
('Sabrina', '82740928731', 'sabrina@gmail.com'),
('Gustavo', '12345678901', 'gustavo@gmail.com'),
('Lucia', '09876543210', 'lucia@gmail.com'),
('Isabela', '28136202919', 'isabela@gmail.com'),
('Maria', '63792333999', 'maria@gmail.com'),
('Nicolas', '26153192817', 'nicolas@gmail.com'),
('Jade', '91836481012', 'jade@gmail.com');

INSERT INTO pedido (id_cliente, data_hora_pedido, status_pedido, taxa_servico_pedido, valor_total_pedido)
VALUES
(1, NOW(), 'Pendente', 0.08, 432.00),
(2, NOW(), 'Pago', 0.08, 756.00),
(3, NOW(), 'Cancelado', 0.08, 1944.00),
(4, NOW(), 'Estornado', 0.10, 77.00),
(5, NOW(), DEFAULT, 0.08, 1512.00),                                                                                                                                       
(6, NOW(), 'Cancelado', 0.10, 154.00),
(7, NOW(), 'Pago', 0.08, 7560.00),
(8, NOW(), 'Estornado', 0.08, 810.00),
(9, NOW(), 'Cancelado', 0.08, 2160.00),
(10, NOW(), 'Pendente', 0.08, 756.00);

INSERT INTO item_pedido (id_pedido, id_lote, quantidade_item_pedido, preco_unitario_item)
VALUES
(1, 2, 1, 400),
(2, 5, 1, 700.00),
(3, 11, 1, 1800.00),
(4, 13, 1, 70.00),
(5, 16, 1, 1400.00),
(6, 20, 1, 140.00),
(7, 23, 1, 3000.00),
(7, 27, 1, 4000.00),
(8, 28, 1, 750.00),
(9, 32, 1, 2000.00),
(10, 34, 1, 700.00);

INSERT INTO pagamento (id_pedido, metodo_pagamento, data_hora_confirmacao_pagamento, valor_liquido_pagamento)
VALUES
(2, 'Cartão de crédito', NOW() + INTERVAL 5 MINUTE, 700.00),
(4, 'Boleto', NOW() + INTERVAL 10 MINUTE, 70.00),
(7, 'Pix', NOW() + INTERVAL 5 MINUTE, 7000.00),
(8, 'Cartão de crédito', NOW() + INTERVAL 10 MINUTE, 750.00);

-- Update 1: altera o e-mail de um participante 
UPDATE participante 
SET email_cliente = 'patriciasilva@gmail.com'
WHERE id_cliente = 1;

SELECT * FROM participante;

-- Update 2: altera o status do pedido 
UPDATE pedido 
SET status_pedido = 'Pago'
WHERE id_pedido = 3;

SELECT * FROM pedido;

-- Delete 1: exclui item do pedido afetar tabelas pai
DELETE FROM item_pedido
WHERE id_item_pedido = 1;

SELECT * FROM item_pedido;

-- Delete 2: exclui um pagamento existente
DELETE FROM pagamento
WHERE id_pagamento = 1;

SELECT * FROM pagamento
