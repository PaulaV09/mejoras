DELIMITER $$

/* =========================================================
TABLA: propiedad
========================================================= */

CREATE PROCEDURE sp_insert_propiedad(
    IN p_titulo VARCHAR(150),
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(12,2),
    IN p_ciudad_id INT,
    IN p_tipo_propiedad_id INT,
    IN p_estado_propiedad_id INT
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
        (v_sqlstate,v_mensaje,'sp_insert_propiedad',CURRENT_USER());
    END;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_mensaje = MESSAGE_TEXT;

        INSERT INTO log_errores
        (sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES
        (v_sqlstate,v_mensaje,'sp_insert_propiedad WARNING',CURRENT_USER());
    END;

    START TRANSACTION;

    SET @sql = '
        INSERT INTO propiedad
        (titulo,descripcion,precio,ciudad_id,tipo_propiedad_id,estado_propiedad_id)
        VALUES (?,?,?,?,?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @titulo = p_titulo;
    SET @descripcion = p_descripcion;
    SET @precio = p_precio;
    SET @ciudad = p_ciudad_id;
    SET @tipo = p_tipo_propiedad_id;
    SET @estado = p_estado_propiedad_id;

    EXECUTE stmt USING @titulo,@descripcion,@precio,@ciudad,@tipo,@estado;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_get_propiedad_by_id(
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
        VALUES
        (NULL,v_sqlstate,v_mensaje,'sp_get_propiedad_by_id',NOW(),CURRENT_USER());
    END;

    SELECT *
    FROM propiedad
    WHERE propiedad_id = p_id;

END$$


CREATE PROCEDURE sp_update_propiedad(
    IN p_id INT,
    IN p_titulo VARCHAR(150),
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(12,2),
    IN p_ciudad_id INT,
    IN p_tipo_propiedad_id INT,
    IN p_estado_propiedad_id INT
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
        (NULL,v_sqlstate,v_mensaje,'sp_update_propiedad',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        UPDATE propiedad
        SET titulo=?,descripcion=?,precio=?,ciudad_id=?,tipo_propiedad_id=?,estado_propiedad_id=?
        WHERE propiedad_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @titulo=p_titulo;
    SET @descripcion=p_descripcion;
    SET @precio=p_precio;
    SET @ciudad=p_ciudad_id;
    SET @tipo=p_tipo_propiedad_id;
    SET @estado=p_estado_propiedad_id;
    SET @id=p_id;

    EXECUTE stmt USING @titulo,@descripcion,@precio,@ciudad,@tipo,@estado,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_propiedad(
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
        (NULL,v_sqlstate,v_mensaje,'sp_delete_propiedad',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        DELETE FROM propiedad
        WHERE propiedad_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @id=p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: propiedad_agente
========================================================= */

CREATE PROCEDURE sp_insert_propiedad_agente(
    IN p_propiedad_id INT,
    IN p_agente_id INT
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
        VALUES(NULL,v_sqlstate,v_mensaje,'sp_insert_propiedad_agente',NOW(),CURRENT_USER());

    END;

    START TRANSACTION;

    SET @sql='
        INSERT INTO propiedad_agente(propiedad_id,agente_id)
        VALUES(?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @propiedad=p_propiedad_id;
    SET @agente=p_agente_id;

    EXECUTE stmt USING @propiedad,@agente;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_propiedad_agente(
    IN p_propiedad_id INT,
    IN p_agente_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM propiedad_agente
        WHERE propiedad_id=? AND agente_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @propiedad=p_propiedad_id;
    SET @agente=p_agente_id;

    EXECUTE stmt USING @propiedad,@agente;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: tipo_pago
========================================================= */

CREATE PROCEDURE sp_insert_tipo_pago(
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        INSERT INTO tipo_pago(nombre)
        VALUES(?)
    ';

    PREPARE stmt FROM @sql;

    SET @nombre=p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_update_tipo_pago(
    IN p_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        UPDATE tipo_pago
        SET nombre=?
        WHERE tipo_pago_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @nombre=p_nombre;
    SET @id=p_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_tipo_pago(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM tipo_pago
        WHERE tipo_pago_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @id=p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


/* =========================================================
TABLA: contrato
========================================================= */

CREATE PROCEDURE sp_insert_contrato(
    IN p_cliente_id INT,
    IN p_propiedad_id INT,
    IN p_tipo_contrato_id INT,
    IN p_estado_contrato_id INT,
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE,
    IN p_valor DECIMAL(12,2)
)
BEGIN

    START TRANSACTION;

    SET @sql='
        INSERT INTO contrato
        (cliente_id,propiedad_id,tipo_contrato_id,estado_contrato_id,fecha_inicio,fecha_fin,valor)
        VALUES (?,?,?,?,?,?,?)
    ';

    PREPARE stmt FROM @sql;

    SET @cliente=p_cliente_id;
    SET @propiedad=p_propiedad_id;
    SET @tipo=p_tipo_contrato_id;
    SET @estado=p_estado_contrato_id;
    SET @inicio=p_fecha_inicio;
    SET @fin=p_fecha_fin;
    SET @valor=p_valor;

    EXECUTE stmt USING @cliente,@propiedad,@tipo,@estado,@inicio,@fin,@valor;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_update_contrato(
    IN p_id INT,
    IN p_estado_contrato_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        UPDATE contrato
        SET estado_contrato_id=?
        WHERE contrato_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @estado=p_estado_contrato_id;
    SET @id=p_id;

    EXECUTE stmt USING @estado,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$


CREATE PROCEDURE sp_delete_contrato(
    IN p_id INT
)
BEGIN

    START TRANSACTION;

    SET @sql='
        DELETE FROM contrato
        WHERE contrato_id=?
    ';

    PREPARE stmt FROM @sql;

    SET @id=p_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END$$

DELIMITER ;