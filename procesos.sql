/* =========================================================
PROCEDIMIENTOS ALMACENADOS DE NEGOCIO
Sistema Inmobiliario
========================================================= */

DELIMITER $$


/* =========================================================
PROCEDIMIENTO 1
Obtiene todas las propiedades disponibles para venta o arriendo
========================================================= */

CREATE PROCEDURE sp_propiedades_disponibles()
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_propiedades_disponibles',CURRENT_USER());

END;

SET @sql = '
SELECT p.*
FROM propiedad p
JOIN estado_propiedad ep
ON p.estado_propiedad_id = ep.estado_propiedad_id
WHERE ep.nombre = "DISPONIBLE"
';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 2
Obtiene todas las propiedades de un agente específico
========================================================= */

CREATE PROCEDURE sp_propiedades_por_agente(
IN p_agente_id INT
)
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_propiedades_por_agente',CURRENT_USER());

END;

SET @sql = '
SELECT p.*
FROM propiedad p
JOIN propiedad_agente pa
ON p.propiedad_id = pa.propiedad_id
WHERE pa.agente_id = ?
';

PREPARE stmt FROM @sql;

SET @agente = p_agente_id;

EXECUTE stmt USING @agente;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 3
Calcula el total pagado en un contrato
========================================================= */

CREATE PROCEDURE sp_total_pagado_contrato(
IN p_contrato_id INT
)
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_total_pagado_contrato',CURRENT_USER());

END;

SET @sql = '
SELECT SUM(monto) AS total_pagado
FROM pago
WHERE contrato_id = ?
';

PREPARE stmt FROM @sql;

SET @contrato = p_contrato_id;

EXECUTE stmt USING @contrato;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 4
Obtiene contratos activos
========================================================= */

CREATE PROCEDURE sp_contratos_activos()
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_contratos_activos',CURRENT_USER());

END;

SET @sql = '
SELECT *
FROM contrato
WHERE fecha_fin >= CURDATE()
';

PREPARE stmt FROM @sql;

EXECUTE stmt;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 5
Busca propiedades por ciudad
========================================================= */

CREATE PROCEDURE sp_propiedades_por_ciudad(
IN p_ciudad_id INT
)
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_propiedades_por_ciudad',CURRENT_USER());

END;

SET @sql = '
SELECT *
FROM propiedad
WHERE ciudad_id = ?
';

PREPARE stmt FROM @sql;

SET @ciudad = p_ciudad_id;

EXECUTE stmt USING @ciudad;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 6
Obtiene clientes con contratos activos
========================================================= */

CREATE PROCEDURE sp_clientes_contratos_activos()
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_clientes_contratos_activos',CURRENT_USER());

END;

SET @sql = '
SELECT DISTINCT c.*
FROM cliente c
JOIN contrato_cliente cc
ON c.cliente_id = cc.cliente_id
JOIN contrato co
ON co.contrato_id = cc.contrato_id
WHERE co.fecha_fin >= CURDATE()
';

PREPARE stmt FROM @sql;

EXECUTE stmt;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 7
Obtiene pagos realizados en un rango de fechas
========================================================= */

CREATE PROCEDURE sp_pagos_por_rango_fecha(
IN p_fecha_inicio DATE,
IN p_fecha_fin DATE
)
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_pagos_por_rango_fecha',CURRENT_USER());

END;

SET @sql = '
SELECT *
FROM pago
WHERE fecha_pago BETWEEN ? AND ?
';

PREPARE stmt FROM @sql;

SET @fi = p_fecha_inicio;
SET @ff = p_fecha_fin;

EXECUTE stmt USING @fi,@ff;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 8
Obtiene propiedades más costosas
========================================================= */

CREATE PROCEDURE sp_top_propiedades_costosas(
IN p_limite INT
)
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_top_propiedades_costosas',CURRENT_USER());

END;

SET @sql = '
SELECT *
FROM propiedad
ORDER BY precio DESC
LIMIT ?
';

PREPARE stmt FROM @sql;

SET @lim = p_limite;

EXECUTE stmt USING @lim;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 9
Obtiene agentes activos
========================================================= */

CREATE PROCEDURE sp_agentes_activos()
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_agentes_activos',CURRENT_USER());

END;

SET @sql = '
SELECT a.*
FROM agente a
JOIN estado_agente ea
ON a.estado_agente_id = ea.estado_agente_id
WHERE ea.nombre = "ACTIVO"
';

PREPARE stmt FROM @sql;

EXECUTE stmt;

DEALLOCATE PREPARE stmt;

END$$



/* =========================================================
PROCEDIMIENTO 10
Obtiene estadísticas generales del sistema
========================================================= */

CREATE PROCEDURE sp_estadisticas_generales()
BEGIN

DECLARE v_sqlstate VARCHAR(10);
DECLARE v_mensaje TEXT;

DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
BEGIN

GET DIAGNOSTICS CONDITION 1
v_sqlstate = RETURNED_SQLSTATE,
v_mensaje = MESSAGE_TEXT;

INSERT INTO log_errores
(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
VALUES
(v_sqlstate,v_mensaje,'sp_estadisticas_generales',CURRENT_USER());

END;

SET @sql = '
SELECT
(SELECT COUNT(*) FROM propiedad) AS total_propiedades,
(SELECT COUNT(*) FROM cliente) AS total_clientes,
(SELECT COUNT(*) FROM contrato) AS total_contratos,
(SELECT SUM(monto) FROM pago) AS total_pagos
';

PREPARE stmt FROM @sql;

EXECUTE stmt;

DEALLOCATE PREPARE stmt;

END$$


DELIMITER ;