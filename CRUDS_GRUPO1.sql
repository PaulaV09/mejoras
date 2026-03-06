USE inmobiliaria_db;

DELIMITER $$

/* =========================================================
TABLA: pais
========================================================= */

/* CREATE PAIS */
CREATE PROCEDURE sp_create_pais(
    IN p_nombre VARCHAR(80),
    IN p_codigo_iso CHAR(3)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error al insertar pais','sp_create_pais',USER());
        ROLLBACK;
    END;

    DECLARE EXIT HANDLER FOR SQLWARNING
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('WARNING','Advertencia al insertar pais','sp_create_pais',USER());
    END;

    START TRANSACTION;

    SET @sql = 'INSERT INTO pais(nombre,codigo_iso) VALUES(?,?)';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @iso = p_codigo_iso;

    EXECUTE stmt USING @nombre,@iso;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* READ PAIS */
CREATE PROCEDURE sp_read_pais(
    IN p_pais_id INT
)
BEGIN

    SET @sql = 'SELECT * FROM pais WHERE pais_id = ?';

    PREPARE stmt FROM @sql;

    SET @id = p_pais_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

END $$


/* UPDATE PAIS */
CREATE PROCEDURE sp_update_pais(
    IN p_pais_id INT,
    IN p_nombre VARCHAR(80),
    IN p_codigo_iso CHAR(3)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error actualizando pais','sp_update_pais',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='UPDATE pais SET nombre=?, codigo_iso=? WHERE pais_id=?';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @iso = p_codigo_iso;
    SET @id = p_pais_id;

    EXECUTE stmt USING @nombre,@iso,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* DELETE PAIS */
CREATE PROCEDURE sp_delete_pais(
    IN p_pais_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error eliminando pais','sp_delete_pais',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='DELETE FROM pais WHERE pais_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_pais_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* =========================================================
TABLA: ciudad
========================================================= */


/* CREATE CIUDAD */
CREATE PROCEDURE sp_create_ciudad(
    IN p_nombre VARCHAR(80),
    IN p_pais_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error insertando ciudad','sp_create_ciudad',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='INSERT INTO ciudad(nombre,pais_id) VALUES(?,?)';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @pais = p_pais_id;

    EXECUTE stmt USING @nombre,@pais;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* READ CIUDAD */
CREATE PROCEDURE sp_read_ciudad(
    IN p_ciudad_id INT
)
BEGIN

    SET @sql='SELECT * FROM ciudad WHERE ciudad_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_ciudad_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

END $$


/* UPDATE CIUDAD */
CREATE PROCEDURE sp_update_ciudad(
    IN p_ciudad_id INT,
    IN p_nombre VARCHAR(80),
    IN p_pais_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error actualizando ciudad','sp_update_ciudad',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='UPDATE ciudad SET nombre=?,pais_id=? WHERE ciudad_id=?';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @pais = p_pais_id;
    SET @id = p_ciudad_id;

    EXECUTE stmt USING @nombre,@pais,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* DELETE CIUDAD */
CREATE PROCEDURE sp_delete_ciudad(
    IN p_ciudad_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error eliminando ciudad','sp_delete_ciudad',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='DELETE FROM ciudad WHERE ciudad_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_ciudad_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* =========================================================
TABLA: tipo_inmueble
========================================================= */


/* CREATE */
CREATE PROCEDURE sp_create_tipo_inmueble(
    IN p_nombre VARCHAR(80)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error insertando tipo_inmueble','sp_create_tipo_inmueble',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='INSERT INTO tipo_inmueble(nombre) VALUES(?)';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* READ */
CREATE PROCEDURE sp_read_tipo_inmueble(
    IN p_tipo_id INT
)
BEGIN

    SET @sql='SELECT * FROM tipo_inmueble WHERE tipo_inmueble_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_tipo_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

END $$


/* UPDATE */
CREATE PROCEDURE sp_update_tipo_inmueble(
    IN p_tipo_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error actualizando tipo_inmueble','sp_update_tipo_inmueble',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='UPDATE tipo_inmueble SET nombre=? WHERE tipo_inmueble_id=?';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_tipo_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* DELETE */
CREATE PROCEDURE sp_delete_tipo_inmueble(
    IN p_tipo_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error eliminando tipo_inmueble','sp_delete_tipo_inmueble',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='DELETE FROM tipo_inmueble WHERE tipo_inmueble_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_tipo_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* =========================================================
TABLA: tipo_contrato
========================================================= */


/* CREATE */
CREATE PROCEDURE sp_create_tipo_contrato(
    IN p_nombre VARCHAR(80)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error insertando tipo_contrato','sp_create_tipo_contrato',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='INSERT INTO tipo_contrato(nombre) VALUES(?)';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;

    EXECUTE stmt USING @nombre;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* READ */
CREATE PROCEDURE sp_read_tipo_contrato(
    IN p_tipo_id INT
)
BEGIN

    SET @sql='SELECT * FROM tipo_contrato WHERE tipo_contrato_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_tipo_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

END $$


/* UPDATE */
CREATE PROCEDURE sp_update_tipo_contrato(
    IN p_tipo_id INT,
    IN p_nombre VARCHAR(80)
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error actualizando tipo_contrato','sp_update_tipo_contrato',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='UPDATE tipo_contrato SET nombre=? WHERE tipo_contrato_id=?';

    PREPARE stmt FROM @sql;

    SET @nombre = p_nombre;
    SET @id = p_tipo_id;

    EXECUTE stmt USING @nombre,@id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$


/* DELETE */
CREATE PROCEDURE sp_delete_tipo_contrato(
    IN p_tipo_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO log_errores(sqlstate_cod,mensaje,procedimiento,usuario_mysql)
        VALUES('ERROR','Error eliminando tipo_contrato','sp_delete_tipo_contrato',USER());
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @sql='DELETE FROM tipo_contrato WHERE tipo_contrato_id=?';

    PREPARE stmt FROM @sql;

    SET @id = p_tipo_id;

    EXECUTE stmt USING @id;

    DEALLOCATE PREPARE stmt;

    COMMIT;

END $$

DELIMITER ;