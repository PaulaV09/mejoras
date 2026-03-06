DELIMITER $$

/* =========================================================
TABLA: tipo_propiedad
========================================================= */

CREATE PROCEDURE sp_insert_tipo_propiedad(
    IN p_nombre VARCHAR(80)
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
        (v_sqlstate,v_mensaje,'sp_insert_tipo_propiedad',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_tipo_propiedad WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO tipo_propiedad(nombre)
        VALUES (?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_tipo_propiedad_by_id(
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
        (v_sqlstate,v_mensaje,'sp_get_tipo_propiedad_by_id',CURRENT_USER());
    END;

    SELECT *
    FROM tipo_propiedad
    WHERE tipo_propiedad_id = p_id;

END$$


CREATE PROCEDURE sp_update_tipo_propiedad(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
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
        (v_sqlstate,v_mensaje,'sp_update_tipo_propiedad',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_tipo_propiedad WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        UPDATE tipo_propiedad
        SET nombre = ?
        WHERE tipo_propiedad_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_tipo_propiedad(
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
        (v_sqlstate,v_mensaje,'sp_delete_tipo_propiedad',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_tipo_propiedad WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        DELETE FROM tipo_propiedad
        WHERE tipo_propiedad_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: estado_propiedad
========================================================= */

CREATE PROCEDURE sp_insert_estado_propiedad(
    IN p_nombre VARCHAR(80)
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
        VALUES
        (NULL,v_sqlstate,v_mensaje,'sp_insert_estado_propiedad',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        INSERT INTO estado_propiedad(nombre)
        VALUES (?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_estado_propiedad_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM estado_propiedad
    WHERE estado_propiedad_id = p_id;

END$$


CREATE PROCEDURE sp_update_estado_propiedad(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        UPDATE estado_propiedad
        SET nombre = ?
        WHERE estado_propiedad_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_estado_propiedad(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM estado_propiedad
        WHERE estado_propiedad_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: tipo_contrato
========================================================= */

CREATE PROCEDURE sp_insert_tipo_contrato(
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        INSERT INTO tipo_contrato(nombre)
        VALUES (?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_tipo_contrato_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM tipo_contrato
    WHERE tipo_contrato_id = p_id;

END$$


CREATE PROCEDURE sp_update_tipo_contrato(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        UPDATE tipo_contrato
        SET nombre = ?
        WHERE tipo_contrato_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_tipo_contrato(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM tipo_contrato
        WHERE tipo_contrato_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: estado_contrato
========================================================= */

CREATE PROCEDURE sp_insert_estado_contrato(
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        INSERT INTO estado_contrato(nombre)
        VALUES (?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_estado_contrato_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM estado_contrato
    WHERE estado_contrato_id = p_id;

END$$


CREATE PROCEDURE sp_update_estado_contrato(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        UPDATE estado_contrato
        SET nombre = ?
        WHERE estado_contrato_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_estado_contrato(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM estado_contrato
        WHERE estado_contrato_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;