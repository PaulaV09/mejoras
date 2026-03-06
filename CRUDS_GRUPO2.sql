DELIMITER $$

/* =========================================================
TABLA: estado_cliente
========================================================= */

CREATE PROCEDURE sp_insert_estado_cliente(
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
        (v_sqlstate,v_mensaje,'sp_insert_estado_cliente',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_estado_cliente WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO estado_cliente(nombre)
        VALUES (?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_estado_cliente_by_id(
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
        (v_sqlstate,v_mensaje,'sp_get_estado_cliente_by_id',CURRENT_USER());

    END;

    SELECT *
    FROM estado_cliente
    WHERE estado_cliente_id = p_id;

END$$


CREATE PROCEDURE sp_update_estado_cliente(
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
        (v_sqlstate,v_mensaje,'sp_update_estado_cliente',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_estado_cliente WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        UPDATE estado_cliente
        SET nombre = ?
        WHERE estado_cliente_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_estado_cliente(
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
        (v_sqlstate,v_mensaje,'sp_delete_estado_cliente',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_estado_cliente WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        DELETE FROM estado_cliente
        WHERE estado_cliente_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

/* =========================================================
TABLA: cliente
========================================================= */

CREATE PROCEDURE sp_insert_cliente(
    IN p_nombre VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_telefono VARCHAR(30),
    IN p_estado_cliente_id INT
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
        (NULL,v_sqlstate,v_mensaje,'sp_insert_cliente',NOW(),CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        VALUES
        (NULL,v_sqlstate,v_mensaje,'sp_insert_cliente WARNING',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        INSERT INTO cliente(nombre,email,telefono,estado_cliente_id)
        VALUES (?,?,?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @email = p_email;
    SET @telefono = p_telefono;
    SET @estado = p_estado_cliente_id;

    EXECUTE stmt USING @nombre,@email,@telefono,@estado;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_cliente_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM cliente
    WHERE cliente_id = p_id;

END$$


CREATE PROCEDURE sp_update_cliente(
    IN p_id INT,
    IN p_nombre VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_telefono VARCHAR(30),
    IN p_estado_cliente_id INT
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
        (NULL,v_sqlstate,v_mensaje,'sp_update_cliente',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        UPDATE cliente
        SET nombre=?,email=?,telefono=?,estado_cliente_id=?
        WHERE cliente_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @email = p_email;
    SET @telefono = p_telefono;
    SET @estado = p_estado_cliente_id;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@email,@telefono,@estado,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_cliente(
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
        VALUES
        (NULL,v_sqlstate,v_mensaje,'sp_delete_cliente',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        DELETE FROM cliente
        WHERE cliente_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: estado_agente
========================================================= */

CREATE PROCEDURE sp_insert_estado_agente(
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    INSERT INTO estado_agente(nombre)
    VALUES(p_nombre);

    COMMIT;

END$$


CREATE PROCEDURE sp_get_estado_agente_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM estado_agente
    WHERE estado_agente_id = p_id;

END$$


CREATE PROCEDURE sp_update_estado_agente(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    UPDATE estado_agente
    SET nombre = p_nombre
    WHERE estado_agente_id = p_id;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_estado_agente(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    DELETE FROM estado_agente
    WHERE estado_agente_id = p_id;

    COMMIT;

END$$


/* =========================================================
TABLA: agente
========================================================= */

CREATE PROCEDURE sp_insert_agente(
    IN p_nombre VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_telefono VARCHAR(30),
    IN p_estado_agente_id INT
)
BEGIN

    START TRANSACTION;

    INSERT INTO agente(nombre,email,telefono,estado_agente_id)
    VALUES(p_nombre,p_email,p_telefono,p_estado_agente_id);

    COMMIT;

END$$


CREATE PROCEDURE sp_get_agente_by_id(
    IN p_id INT
)
BEGIN

    SELECT *
    FROM agente
    WHERE agente_id = p_id;

END$$


CREATE PROCEDURE sp_update_agente(
    IN p_id INT,
    IN p_nombre VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_telefono VARCHAR(30),
    IN p_estado_agente_id INT
)
BEGIN

    START TRANSACTION;

    UPDATE agente
    SET nombre=p_nombre,
        email=p_email,
        telefono=p_telefono,
        estado_agente_id=p_estado_agente_id
    WHERE agente_id=p_id;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_agente(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    DELETE FROM agente
    WHERE agente_id=p_id;

    COMMIT;

END$$

DELIMITER ;