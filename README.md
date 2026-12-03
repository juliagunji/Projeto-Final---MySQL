# Plataforma de Gestão de Eventos e Ingressos 

## Integrantes do Grupo
- Julia Yumi Gunji (RGM: 11261104095)
- Livia Motta de Souza Oliveira (RGM: 11261101366)

## Ambiente Utilizado
- SGBD: MySQL 8.0.36
- Ferramenta: MySQL Workbench

## Ordem de Execução dos Scripts
1. Executar '01_ddl_estrutura.sql' para criar o schema e tabelas.
2. Executar '02_dml_carga.sql' para popular os dados iniciais.
3. Executar '03_objetos_prog.sql' para compilar Views, Functions, Procedures e Triggers.
4. Executar '04_dql_consultas.sql' para visualizar os relatórios analíticos.

## Justificativa dos Índices Criados
- 'idx_evento_status': criado nas colunas '(data_hora_inicio_evento)' da tabela 'evento' para acelerar buscas de eventos por período e status.
- 'idx_pedido_cliente': criado na coluna '(id_cliente)' da tabela 'pedido' para otimizar o histórico de compras do participante.
