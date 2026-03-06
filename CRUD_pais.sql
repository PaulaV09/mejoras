DELIMITER $$

CREATE PROCEDURE sp_insert_pais(
    IN p_nombre VARCHAR(80),
    IN p_codigo_iso CHAR(3)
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
        (v_sqlstate,v_mensaje,'sp_insert_pais',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_pais WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO pais(nombre,codigo_iso)
        VALUES (?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @iso = p_codigo_iso;

    EXECUTE stmt USING @nombre,@iso;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_get_pais_by_id(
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
        (v_sqlstate,v_mensaje,'sp_get_pais_by_id',CURRENT_USER());
    END;

    SELECT *
    FROM pais
    WHERE pais_id = p_id;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_update_pais(
    IN p_id INT,
    IN p_nombre VARCHAR(80),
    IN p_codigo_iso CHAR(3)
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
        (v_sqlstate,v_mensaje,'sp_update_pais',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_update_pais WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        UPDATE pais
        SET nombre = ?, codigo_iso = ?
        WHERE pais_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @iso = p_codigo_iso;
    SET @id = p_id;

    EXECUTE stmt USING @nombre,@iso,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE sp_delete_pais(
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
        (v_sqlstate,v_mensaje,'sp_delete_pais',CURRENT_USER());

    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN

        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_delete_pais WARNING',CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql = '
        DELETE FROM pais
        WHERE pais_id = ?
    ';

    PREPARE stmt FROM @sql;

    SET @id = p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;