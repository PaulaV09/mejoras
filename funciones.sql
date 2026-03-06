/* =========================================================
FUNCIONES SQL PARA SISTEMA INMOBILIARIO
Estas funciones permiten realizar cálculos frecuentes
dentro del sistema, como deuda pendiente, comisiones,
conteos y métricas de negocio.
========================================================= */


DELIMITER $$


/* =========================================================
1. calcular_deuda_pendiente
Calcula cuánto dinero falta por pagar en un contrato.
========================================================= */
CREATE FUNCTION calcular_deuda_pendiente(p_contrato_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total_contrato DECIMAL(12,2);
    DECLARE total_pagado DECIMAL(12,2);

    SELECT valor_total
    INTO total_contrato
    FROM contrato
    WHERE contrato_id = p_contrato_id;

    SELECT IFNULL(SUM(monto),0)
    INTO total_pagado
    FROM pago
    WHERE contrato_id = p_contrato_id;

    RETURN total_contrato - total_pagado;

END$$


/* =========================================================
2. total_pagos_contrato
Devuelve el total pagado en un contrato específico.
========================================================= */
CREATE FUNCTION total_pagos_contrato(p_contrato_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(12,2);

    SELECT IFNULL(SUM(monto),0)
    INTO total
    FROM pago
    WHERE contrato_id = p_contrato_id;

    RETURN total;

END$$


/* =========================================================
3. total_pagos_cliente
Calcula cuánto dinero ha pagado un cliente en total.
========================================================= */
CREATE FUNCTION total_pagos_cliente(p_cliente_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(12,2);

    SELECT IFNULL(SUM(pg.monto),0)
    INTO total
    FROM pago pg
    JOIN contrato c ON pg.contrato_id = c.contrato_id
    JOIN contrato_cliente cc ON cc.contrato_id = c.contrato_id
    WHERE cc.cliente_id = p_cliente_id;

    RETURN total;

END$$


/* =========================================================
4. calcular_comision_agente
Calcula la comisión de un agente basada en el contrato.
========================================================= */
CREATE FUNCTION calcular_comision_agente(p_contrato_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(12,2);

    SELECT valor_total * 0.03
    INTO total
    FROM contrato
    WHERE contrato_id = p_contrato_id;

    RETURN total;

END$$


/* =========================================================
5. cantidad_contratos_cliente
Retorna el número de contratos asociados a un cliente.
========================================================= */
CREATE FUNCTION cantidad_contratos_cliente(p_cliente_id INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM contrato_cliente
    WHERE cliente_id = p_cliente_id;

    RETURN total;

END$$


/* =========================================================
6. cantidad_contratos_agente
Devuelve el número de contratos gestionados por un agente.
========================================================= */
CREATE FUNCTION cantidad_contratos_agente(p_agente_id INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM contrato
    WHERE agente_id = p_agente_id;

    RETURN total;

END$$


/* =========================================================
7. cantidad_pagos_contrato
Devuelve el número de pagos realizados en un contrato.
========================================================= */
CREATE FUNCTION cantidad_pagos_contrato(p_contrato_id INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM pago
    WHERE contrato_id = p_contrato_id;

    RETURN total;

END$$


/* =========================================================
8. ultimo_pago_contrato
Devuelve la fecha del último pago realizado.
========================================================= */
CREATE FUNCTION ultimo_pago_contrato(p_contrato_id INT)
RETURNS DATE
DETERMINISTIC
BEGIN

    DECLARE fecha DATE;

    SELECT MAX(fecha_pago)
    INTO fecha
    FROM pago
    WHERE contrato_id = p_contrato_id;

    RETURN fecha;

END$$


/* =========================================================
9. valor_promedio_propiedades_ciudad
Calcula el precio promedio de propiedades en una ciudad.
========================================================= */
CREATE FUNCTION valor_promedio_propiedades_ciudad(p_ciudad_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE promedio DECIMAL(12,2);

    SELECT AVG(precio_publicacion)
    INTO promedio
    FROM propiedad
    WHERE ciudad_id = p_ciudad_id;

    RETURN promedio;

END$$


/* =========================================================
10. cantidad_propiedades_ciudad
Devuelve el número de propiedades registradas en una ciudad.
========================================================= */
CREATE FUNCTION cantidad_propiedades_ciudad(p_ciudad_id INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM propiedad
    WHERE ciudad_id = p_ciudad_id;

    RETURN total;

END$$


/* =========================================================
11. total_propiedades
Devuelve el total de propiedades registradas.
========================================================= */
CREATE FUNCTION total_propiedades()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*) INTO total FROM propiedad;

    RETURN total;

END$$


/* =========================================================
12. total_clientes
Devuelve el número total de clientes.
========================================================= */
CREATE FUNCTION total_clientes()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*) INTO total FROM cliente;

    RETURN total;

END$$


/* =========================================================
13. total_agentes
Devuelve el número total de agentes.
========================================================= */
CREATE FUNCTION total_agentes()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*) INTO total FROM agente;

    RETURN total;

END$$


/* =========================================================
14. total_contratos
Devuelve el número total de contratos registrados.
========================================================= */
CREATE FUNCTION total_contratos()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*) INTO total FROM contrato;

    RETURN total;

END$$


/* =========================================================
15. total_pagos
Devuelve el número total de pagos registrados.
========================================================= */
CREATE FUNCTION total_pagos()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*) INTO total FROM pago;

    RETURN total;

END$$


/* =========================================================
16. suma_total_pagos
Calcula el total de dinero recibido en pagos.
========================================================= */
CREATE FUNCTION suma_total_pagos()
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(12,2);

    SELECT IFNULL(SUM(monto),0)
    INTO total
    FROM pago;

    RETURN total;

END$$


/* =========================================================
17. ingresos_por_anio
Calcula ingresos de pagos en un año específico.
========================================================= */
CREATE FUNCTION ingresos_por_anio(p_anio INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(12,2);

    SELECT IFNULL(SUM(monto),0)
    INTO total
    FROM pago
    WHERE YEAR(fecha_pago) = p_anio;

    RETURN total;

END$$


/* =========================================================
18. pagos_mes
Devuelve cuántos pagos se realizaron en un mes específico.
========================================================= */
CREATE FUNCTION pagos_mes(p_anio INT, p_mes INT)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM pago
    WHERE YEAR(fecha_pago) = p_anio
    AND MONTH(fecha_pago) = p_mes;

    RETURN total;

END$$


/* =========================================================
19. propiedades_sin_contrato
Devuelve cuántas propiedades no tienen contrato.
========================================================= */
CREATE FUNCTION propiedades_sin_contrato()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM propiedad p
    LEFT JOIN contrato c
    ON p.propiedad_id = c.propiedad_id
    WHERE c.contrato_id IS NULL;

    RETURN total;

END$$


/* =========================================================
20. contratos_activos
Devuelve el número de contratos activos actualmente.
========================================================= */
CREATE FUNCTION contratos_activos()
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM contrato
    WHERE CURDATE() BETWEEN fecha_inicio AND fecha_fin;

    RETURN total;

END$$

DELIMITER ;
