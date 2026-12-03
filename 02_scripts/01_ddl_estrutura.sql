CREATE DATABASE sistema_eventos;
USE sistema_eventos;

CREATE TABLE organizador(
	id_organizador INT AUTO_INCREMENT PRIMARY KEY,
    nome_organizador VARCHAR(50) NOT NULL,
    documento_organizador VARCHAR(14) NOT NULL UNIQUE,
    tipo_pessoa VARCHAR (8) NOT NULL,
    email_organizador VARCHAR(50) NOT NULL UNIQUE,
    telefone_organizador VARCHAR(11),
   CONSTRAINT ck_tipo_organizador CHECK (tipo_pessoa IN ('Física', 'Jurídica'))

);

CREATE TABLE local_evento(
	id_local INT AUTO_INCREMENT PRIMARY KEY,
    nome_local VARCHAR(50) NOT NULL,
    capacidade_maxima_local INT NOT NULL,
    logradouro_local VARCHAR(50),
    numero_local INT NOT NULL,
    complemento_local VARCHAR(50),
    bairro_local VARCHAR(50),
    cidade_local VARCHAR(50),
    uf_local CHAR(2),
    cep_local CHAR(8) NOT NULL
);

CREATE TABLE evento(
	id_evento INT AUTO_INCREMENT PRIMARY KEY,
    id_organizador INT NOT NULL,
    id_local INT NOT NULL,
    titulo_evento VARCHAR(50) NOT NULL,
    descricao_evento VARCHAR(50),
    categoria_evento VARCHAR(50),
    data_hora_inicio_evento DATETIME NOT NULL,
    data_hora_termino_evento DATETIME NOT NULL,
	status_evento VARCHAR(12) NOT NULL DEFAULT 'Agendado',
    CONSTRAINT ck_status_evento CHECK (status_evento IN ('Agendado', 'Em andamento', 'Encerrado', 'Cancelado')),
    CONSTRAINT ck_data_evento CHECK (data_hora_termino_evento > data_hora_inicio_evento),
    FOREIGN KEY (id_organizador) REFERENCES organizador (id_organizador),
    FOREIGN KEY (id_local) REFERENCES local_evento (id_local)
);

CREATE TABLE lote(
	id_lote INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT NOT NULL,
    nome_lote VARCHAR(50) NOT NULL,
    preco_unitario_ingresso DECIMAL(10,2) NOT NULL,
    quantidade_total_lote INT NOT NULL,
    quantidade_disponivel_lote INT NOT NULL,
    data_inicio_venda DATETIME NOT NULL,
    data_fim_venda DATETIME NOT NULL,
    validade_venda DATETIME,
    CONSTRAINT ck_data CHECK (data_fim_venda > data_inicio_venda),
    CONSTRAINT ck_preco_unitario CHECK (preco_unitario_ingresso >= 0),
    CONSTRAINT ck_quantidade_total CHECK (quantidade_disponivel_lote >= 0 AND quantidade_disponivel_lote <= quantidade_total_lote ),
    FOREIGN KEY (id_evento) REFERENCES evento (id_evento)
);

CREATE TABLE participante(
	id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(50) NOT NULL,
    cpf_cliente CHAR (11) UNIQUE NOT NULL,
    email_cliente VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE pedido(
	id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_hora_pedido DATETIME,
    status_pedido VARCHAR(9) DEFAULT 'Pendente',
    taxa_servico_pedido DECIMAL(10,2) NOT NULL DEFAULT 0,
    valor_total_pedido DECIMAL(10,2) NOT NULL,
    CONSTRAINT ck_status_pedido CHECK (status_pedido IN ('Pendente', 'Pago', 'Cancelado', 'Estornado')),
    FOREIGN KEY (id_cliente) REFERENCES participante (id_cliente)
);

CREATE TABLE item_pedido(
	id_item_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_lote INT NOT NULL,
    quantidade_item_pedido INT NOT NULL DEFAULT 1,
    preco_unitario_item DECIMAL(10,2),
    CONSTRAINT ck_quantidade CHECK (quantidade_item_pedido > 0),
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido),
    FOREIGN KEY (id_lote) REFERENCES lote (id_lote)
);

CREATE TABLE pagamento(
	id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    metodo_pagamento VARCHAR(17) NOT NULL,
    data_hora_confirmacao_pagamento DATETIME,
    valor_liquido_pagamento DECIMAL(10,2) NOT NULL,
    CONSTRAINT ck_metodo_pagamento CHECK (metodo_pagamento IN ('Pix', 'Cartão de crédito', 'Boleto')),
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido)
);

CREATE TABLE log_alteracao_preco (
    id_log_alteracao INT AUTO_INCREMENT PRIMARY KEY,
    id_lote INT NOT NULL,
    usuario_alteracao VARCHAR(50) NOT NULL,
    data_hora_alteracao DATETIME,
    valor_antigo_alteracao DECIMAL(10 , 2 ) NOT NULL,
    valor_novo_alteracao DECIMAL(10 , 2 ) NOT NULL,
    FOREIGN KEY (id_lote) REFERENCES lote (id_lote)
);

CREATE INDEX idx_evento_status ON evento (data_hora_inicio_evento, status_evento);
CREATE INDEX idx_pedido_cliente ON pedido (id_cliente);
