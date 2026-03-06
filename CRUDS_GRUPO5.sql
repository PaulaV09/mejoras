DELIMITER $$

CREATE PROCEDURE sp_insert_contrato_cliente(
    IN p_contrato_id INT,
    IN p_cliente_id INT
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_contrato_cliente',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_contrato_cliente WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO contrato_cliente(contrato_id,cliente_id)
        VALUES (?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @contrato = p_contrato_id;
    SET @cliente = p_cliente_id;

    EXECUTE stmt USING @contrato,@cliente;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_get_contrato_cliente_by_id(
    IN p_id INT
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
        (v_sqlstate,v_mensaje,'sp_get_contrato_cliente_by_id',CURRENT_USER());
    END;

    SELECT *
    FROM contrato_cliente
    WHERE contrato_cliente_id = p_id;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_update_contrato_cliente(
    IN p_id INT,
    IN p_contrato_id INT,
    IN p_cliente_id INT
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_contrato_cliente',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_contrato_cliente WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        UPDATE contrato_cliente
        SET contrato_id = ?, cliente_id = ?
        WHERE contrato_cliente_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @contrato = p_contrato_id;
    SET @cliente = p_cliente_id;
    SET @id = p_id;

    EXECUTE stmt USING @contrato,@cliente,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_delete_contrato_cliente(
    IN p_id INT
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_contrato_cliente',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_contrato_cliente WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        DELETE FROM contrato_cliente
        WHERE contrato_cliente_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_insert_pago(
    IN p_contrato_id INT,
    IN p_tipo_pago_id INT,
    IN p_monto DECIMAL(12,2),
    IN p_fecha_pago DATE
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_pago',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_pago WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO pago(contrato_id,tipo_pago_id,monto,fecha_pago)
        VALUES (?,?,?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @contrato = p_contrato_id;
    SET @tipo = p_tipo_pago_id;
    SET @monto = p_monto;
    SET @fecha = p_fecha_pago;

    EXECUTE stmt USING @contrato,@tipo,@monto,@fecha;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_get_pago_by_id(
    IN p_id INT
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
        (v_sqlstate,v_mensaje,'sp_get_pago_by_id',CURRENT_USER());
    END;

    SELECT *
    FROM pago
    WHERE pago_id = p_id;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_update_pago(
    IN p_id INT,
    IN p_tipo_pago_id INT,
    IN p_monto DECIMAL(12,2),
    IN p_fecha_pago DATE
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_pago',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_pago WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        UPDATE pago
        SET tipo_pago_id = ?, monto = ?, fecha_pago = ?
        WHERE pago_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @tipo = p_tipo_pago_id;
    SET @monto = p_monto;
    SET @fecha = p_fecha_pago;
    SET @id = p_id;

    EXECUTE stmt USING @tipo,@monto,@fecha,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_delete_pago(
    IN p_id INT
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_pago',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_pago WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        DELETE FROM pago
        WHERE pago_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_insert_reporte_mensual_pagos(
    IN p_mes INT,
    IN p_anio INT,
    IN p_total_pagos DECIMAL(14,2)
)
BEGIN

    DECLARE v_sqlstate VARCHAR(10);
    DECLARE v_mensaje TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        ROLLBACK;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_reporte_mensual_pagos',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_reporte_mensual_pagos WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO reporte_mensual_pagos(mes,anio,total_pagos)
        VALUES (?,?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @mes = p_mes;
    SET @anio = p_anio;
    SET @total = p_total_pagos;

    EXECUTE stmt USING @mes,@anio,@total;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

