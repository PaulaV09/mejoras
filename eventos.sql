/* =========================================================
EVENTOS PROGRAMADOS - SISTEMA INMOBILIARIO
Automatización de tareas administrativas y reportes
========================================================= */

SET GLOBAL event_scheduler = ON;



/* =========================================================
EVENTO 1
Genera automáticamente el reporte mensual de pagos
========================================================= */

DELIMITER $$

CREATE EVENT ev_generar_reporte_mensual_pagos
ON SCHEDULE
EVERY 1 MONTH
STARTS '2026-01-01 00:00:00'
DO
BEGIN

INSERT INTO reporte_mensual_pagos
(mes,anio,total_pagos,total_monto)

SELECT
MONTH(fecha_pago),
YEAR(fecha_pago),
COUNT(*),
SUM(monto)
FROM pago
WHERE MONTH(fecha_pago) = MONTH(CURRENT_DATE - INTERVAL 1 MONTH)
AND YEAR(fecha_pago) = YEAR(CURRENT_DATE - INTERVAL 1 MONTH);

END$$

DELIMITER ;



/* =========================================================
EVENTO 2
Cerrar contratos que ya vencieron
========================================================= */

DELIMITER $$

CREATE EVENT ev_cerrar_contratos_vencidos
ON SCHEDULE
EVERY 1 DAY
DO
BEGIN

UPDATE contrato
SET estado_contrato_id = (
    SELECT estado_contrato_id
    FROM estado_contrato
    WHERE nombre = 'FINALIZADO'
    LIMIT 1
)
WHERE fecha_fin < CURDATE();

END$$

DELIMITER ;



/* =========================================================
EVENTO 3
Registrar propiedades sin agente asignado
========================================================= */

DELIMITER $$

CREATE EVENT ev_propiedades_sin_agente
ON SCHEDULE
EVERY 1 WEEK
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,registro_id)

SELECT
'propiedad',
'PROPIEDAD_SIN_AGENTE',
p.propiedad_id
FROM propiedad p
LEFT JOIN propiedad_agente pa
ON p.propiedad_id = pa.propiedad_id
WHERE pa.propiedad_id IS NULL;

END$$

DELIMITER ;



/* =========================================================
EVENTO 4
Detectar pagos atrasados
========================================================= */

DELIMITER $$

CREATE EVENT ev_detectar_pagos_atrasados
ON SCHEDULE
EVERY 1 DAY
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,registro_id)

SELECT
'contrato',
'PAGO_ATRASADO',
c.contrato_id
FROM contrato c
LEFT JOIN pago p
ON c.contrato_id = p.contrato_id
WHERE p.fecha_pago IS NULL
AND c.fecha_inicio < CURDATE() - INTERVAL 30 DAY;

END$$

DELIMITER ;



/* =========================================================
EVENTO 5
Actualizar propiedades publicadas hace más de 1 año
========================================================= */

DELIMITER $$

CREATE EVENT ev_propiedades_antiguas
ON SCHEDULE
EVERY 1 MONTH
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,registro_id)

SELECT
'propiedad',
'PROPIEDAD_ANTIGUA',
propiedad_id
FROM propiedad
WHERE fecha_publicacion < CURDATE() - INTERVAL 1 YEAR;

END$$

DELIMITER ;



/* =========================================================
EVENTO 6
Eliminar registros de log mayores a 2 años
========================================================= */

DELIMITER $$

CREATE EVENT ev_limpiar_logs_antiguos
ON SCHEDULE
EVERY 1 MONTH
DO
BEGIN

DELETE FROM log_sistema
WHERE fecha_evento < CURDATE() - INTERVAL 2 YEAR;

END$$

DELIMITER ;



/* =========================================================
EVENTO 7
Detectar agentes sin propiedades asignadas
========================================================= */

DELIMITER $$

CREATE EVENT ev_agentes_sin_propiedades
ON SCHEDULE
EVERY 1 WEEK
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,registro_id)

SELECT
'agente',
'AGENTE_SIN_PROPIEDADES',
a.agente_id
FROM agente a
LEFT JOIN propiedad_agente pa
ON a.agente_id = pa.agente_id
WHERE pa.agente_id IS NULL;

END$$

DELIMITER ;



/* =========================================================
EVENTO 8
Generar estadísticas mensuales de contratos
========================================================= */

DELIMITER $$

CREATE EVENT ev_estadisticas_contratos
ON SCHEDULE
EVERY 1 MONTH
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,valor_nuevo)

SELECT
'contrato',
'ESTADISTICA_MENSUAL',
JSON_OBJECT(
'total_contratos',COUNT(*),
'valor_total',SUM(valor_total)
)
FROM contrato
WHERE MONTH(fecha_inicio) = MONTH(CURRENT_DATE - INTERVAL 1 MONTH);

END$$

DELIMITER ;



/* =========================================================
EVENTO 9
Detectar clientes con múltiples contratos activos
========================================================= */

DELIMITER $$

CREATE EVENT ev_clientes_multiples_contratos
ON SCHEDULE
EVERY 1 WEEK
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,registro_id)

SELECT
'cliente',
'MULTIPLES_CONTRATOS',
cliente_id
FROM contrato_cliente
GROUP BY cliente_id
HAVING COUNT(*) > 3;

END$$

DELIMITER ;



/* =========================================================
EVENTO 10
Recalcular estadísticas de pagos diariamente
========================================================= */

DELIMITER $$

CREATE EVENT ev_estadisticas_pagos
ON SCHEDULE
EVERY 1 DAY
DO
BEGIN

INSERT INTO log_sistema
(tabla_afectada,accion,valor_nuevo)

SELECT
'pago',
'RESUMEN_DIARIO',
JSON_OBJECT(
'total_pagos',COUNT(*),
'monto_total',SUM(monto)
)
FROM pago
WHERE DATE(fecha_pago) = CURDATE();

END$$

DELIMITER ;