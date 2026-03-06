/* =========================================================
TRIGGERS SISTEMA INMOBILIARIO
Automatizan validaciones, auditoría y reglas de negocio
========================================================= */


/* =========================================================
TRIGGER 1
Evita registrar pagos con monto negativo
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_validar_monto
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN

    IF NEW.monto <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El monto del pago debe ser mayor que 0';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 2
Registra auditoría cuando se crea una propiedad
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_propiedad_insert_log
AFTER INSERT ON propiedad
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior,valor_nuevo)
    VALUES
    ('propiedad','INSERT',NEW.propiedad_id,NULL,
     JSON_OBJECT('titulo',NEW.titulo,'precio',NEW.precio_publicacion));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 3
Auditoría cuando se actualiza una propiedad
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_propiedad_update_log
AFTER UPDATE ON propiedad
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior,valor_nuevo)
    VALUES
    ('propiedad','UPDATE',OLD.propiedad_id,
     JSON_OBJECT('titulo',OLD.titulo,'precio',OLD.precio_publicacion),
     JSON_OBJECT('titulo',NEW.titulo,'precio',NEW.precio_publicacion));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 4
Auditoría cuando se elimina una propiedad
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_propiedad_delete_log
AFTER DELETE ON propiedad
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior)
    VALUES
    ('propiedad','DELETE',OLD.propiedad_id,
     JSON_OBJECT('titulo',OLD.titulo,'precio',OLD.precio_publicacion));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 5
Evita contratos con fecha final menor a la inicial
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_contrato_validar_fechas
BEFORE INSERT ON contrato
FOR EACH ROW
BEGIN

    IF NEW.fecha_fin < NEW.fecha_inicio THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La fecha final no puede ser menor a la fecha inicial';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 6
Auditoría creación contrato
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_contrato_insert_log
AFTER INSERT ON contrato
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_nuevo)
    VALUES
    ('contrato','INSERT',NEW.contrato_id,
     JSON_OBJECT('valor_total',NEW.valor_total));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 7
Evita actualizar contrato con valor negativo
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_contrato_validar_valor
BEFORE UPDATE ON contrato
FOR EACH ROW
BEGIN

    IF NEW.valor_total <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El valor del contrato debe ser positivo';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 8
Auditoría actualización contrato
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_contrato_update_log
AFTER UPDATE ON contrato
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior,valor_nuevo)
    VALUES
    ('contrato','UPDATE',OLD.contrato_id,
     JSON_OBJECT('valor_total',OLD.valor_total),
     JSON_OBJECT('valor_total',NEW.valor_total));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 9
Auditoría eliminación contrato
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_contrato_delete_log
AFTER DELETE ON contrato
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior)
    VALUES
    ('contrato','DELETE',OLD.contrato_id,
     JSON_OBJECT('valor_total',OLD.valor_total));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 10
Evita pagos con fecha futura
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_validar_fecha
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN

    IF NEW.fecha_pago > NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se permiten pagos con fecha futura';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 11
Auditoría creación pago
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_insert_log
AFTER INSERT ON pago
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_nuevo)
    VALUES
    ('pago','INSERT',NEW.pago_id,
     JSON_OBJECT('monto',NEW.monto));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 12
Auditoría actualización pago
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_update_log
AFTER UPDATE ON pago
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior,valor_nuevo)
    VALUES
    ('pago','UPDATE',OLD.pago_id,
     JSON_OBJECT('monto',OLD.monto),
     JSON_OBJECT('monto',NEW.monto));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 13
Auditoría eliminación pago
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_delete_log
AFTER DELETE ON pago
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_anterior)
    VALUES
    ('pago','DELETE',OLD.pago_id,
     JSON_OBJECT('monto',OLD.monto));

END$$

DELIMITER ;



/* =========================================================
TRIGGER 14
Evita registrar propiedad con precio negativo
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_propiedad_validar_precio
BEFORE INSERT ON propiedad
FOR EACH ROW
BEGIN

    IF NEW.precio_publicacion <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio de la propiedad debe ser positivo';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 15
Evita agentes duplicados por documento
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_agente_validar_documento
BEFORE INSERT ON agente
FOR EACH ROW
BEGIN

    IF EXISTS (
        SELECT 1
        FROM agente
        WHERE numero_documento = NEW.numero_documento
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ya existe un agente con ese documento';

    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 16
Evita clientes duplicados por documento
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_cliente_validar_documento
BEFORE INSERT ON cliente
FOR EACH ROW
BEGIN

    IF EXISTS (
        SELECT 1
        FROM cliente
        WHERE numero_documento = NEW.numero_documento
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ya existe un cliente con ese documento';

    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 17
Auditoría creación cliente
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_cliente_insert_log
AFTER INSERT ON cliente
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id)
    VALUES
    ('cliente','INSERT',NEW.cliente_id);

END$$

DELIMITER ;



/* =========================================================
TRIGGER 18
Auditoría creación agente
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_agente_insert_log
AFTER INSERT ON agente
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id)
    VALUES
    ('agente','INSERT',NEW.agente_id);

END$$

DELIMITER ;



/* =========================================================
TRIGGER 19
Evita pagos mayores al valor total del contrato
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_pago_validar_exceso
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN

    DECLARE v_total DECIMAL(12,2);
    DECLARE v_pagado DECIMAL(12,2);

    SELECT valor_total
    INTO v_total
    FROM contrato
    WHERE contrato_id = NEW.contrato_id;

    SELECT IFNULL(SUM(monto),0)
    INTO v_pagado
    FROM pago
    WHERE contrato_id = NEW.contrato_id;

    IF (v_pagado + NEW.monto) > v_total THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El pago excede el valor total del contrato';
    END IF;

END$$

DELIMITER ;



/* =========================================================
TRIGGER 20
Auditoría relación propiedad-agente
========================================================= */

DELIMITER $$

CREATE TRIGGER trg_propiedad_agente_insert
AFTER INSERT ON propiedad_agente
FOR EACH ROW
BEGIN

    INSERT INTO log_sistema
    (tabla_afectada,accion,registro_id,valor_nuevo)
    VALUES
    ('propiedad_agente','INSERT',NEW.propiedad_id,
     JSON_OBJECT('agente_id',NEW.agente_id));

END$$

DELIMITER ;

