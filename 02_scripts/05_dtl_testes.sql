USE sistema_eventos;

START TRANSACTION;
UPDATE pedido SET status_pedido = 'Pago' WHERE id_pedido = 1;
ROLLBACK;
SELECT status_pedido FROM pedido WHERE id_pedido = 1;

START TRANSACTION;
UPDATE pedido SET status_pedido = 'Pago' WHERE id_pedido = 1;
COMMIT;
SELECT status_pedido FROM pedido WHERE id_pedido = 1;

UPDATE pedido SET status_pedido = 'Pendente' WHERE id_pedido = 1;