-- Listar todas las propiedades con su ciudad y tipo
SELECT 
    p.propiedad_id,
    p.codigo_propiedad,
    p.titulo,
    c.nombre AS ciudad,
    tp.nombre AS tipo_propiedad,
    ep.nombre AS estado,
    p.precio_publicacion
FROM propiedad p
JOIN ciudad c 
    ON p.ciudad_id = c.ciudad_id
JOIN tipo_propiedad tp 
    ON p.tipo_propiedad_id = tp.tipo_propiedad_id
JOIN estado_propiedad ep 
    ON p.estado_propiedad_id = ep.estado_propiedad_id;

-- Propiedades disponibles
SELECT 
    propiedad_id,
    codigo_propiedad,
    titulo,
    precio_publicacion
FROM propiedad p
JOIN estado_propiedad ep
ON p.estado_propiedad_id = ep.estado_propiedad_id
WHERE ep.nombre = 'DISPONIBLE';

-- 3️⃣ Propiedades por ciudad

SELECT 
    p.propiedad_id,
    p.titulo,
    c.nombre AS ciudad,
    p.precio_publicacion
FROM propiedad p
JOIN ciudad c
ON p.ciudad_id = c.ciudad_id
WHERE c.nombre = 'Bucaramanga';

--  Propiedades por rango de precio
SELECT 
    codigo_propiedad,
    titulo,
    precio_publicacion
FROM propiedad
WHERE precio_publicacion BETWEEN 100000000 AND 400000000;

-- Propiedades administradas por cada agente
SELECT 
    per.nombre AS agente,
    p.codigo_propiedad,
    p.titulo
FROM propiedad_agente pa
JOIN agente a 
    ON pa.agente_id = a.persona_id
JOIN persona per 
    ON a.persona_id = per.persona_id
JOIN propiedad p 
    ON pa.propiedad_id = p.propiedad_id;

-- Contratos activos
SELECT 
    c.contrato_id,
    p.codigo_propiedad,
    ec.nombre AS estado,
    tc.nombre AS tipo_contrato,
    c.fecha_inicio
FROM contrato c
JOIN propiedad p
ON c.propiedad_id = p.propiedad_id
JOIN estado_contrato ec
ON c.estado_contrato_id = ec.estado_contrato_id
JOIN tipo_contrato tc
ON c.tipo_contrato_id = tc.tipo_contrato_id
WHERE ec.nombre = 'ACTIVO';

-- Clientes asociados a un contrato
SELECT 
    c.contrato_id,
    per.nombre AS cliente,
    cc.rol_cliente
FROM contrato_cliente cc
JOIN cliente cl
ON cc.cliente_id = cl.persona_id
JOIN persona per
ON cl.persona_id = per.persona_id
JOIN contrato c
ON cc.contrato_id = c.contrato_id;

-- Total pagado por contrato
SELECT 
    contrato_id,
    SUM(monto) AS total_pagado
FROM pago
GROUP BY contrato_id;

-- Pagos de un contrato específico
SELECT 
    pago_id,
    contrato_id,
    monto,
    fecha_pago,
    numero_cuota
FROM pago
WHERE contrato_id = 2
ORDER BY numero_cuota;

-- Pagos realizados en un rango de fechas
SELECT 
    pago_id,
    monto,
    fecha_pago
FROM pago
WHERE fecha_pago BETWEEN '2026-01-01' AND '2026-12-31';

-- Total ingresos del sistema
SELECT 
    SUM(monto) AS total_ingresos
FROM pago;

-- Cantidad de contratos por tipo
SELECT 
    tc.nombre,
    COUNT(*) AS total
FROM contrato c
JOIN tipo_contrato tc
ON c.tipo_contrato_id = tc.tipo_contrato_id
GROUP BY tc.nombre;

-- Total de propiedades por tipo
SELECT 
    tp.nombre,
    COUNT(*) AS total
FROM propiedad p
JOIN tipo_propiedad tp
ON p.tipo_propiedad_id = tp.tipo_propiedad_id
GROUP BY tp.nombre;

-- Total de propiedades por ciudad
SELECT 
    c.nombre AS ciudad,
    COUNT(*) AS total_propiedades
FROM propiedad p
JOIN ciudad c
ON p.ciudad_id = c.ciudad_id
GROUP BY c.nombre;

-- Contratos gestionados por agente
SELECT 
    per.nombre AS agente,
    COUNT(*) AS total_contratos
FROM contrato c
JOIN agente a
ON c.agente_id = a.persona_id
JOIN persona per
ON a.persona_id = per.persona_id
GROUP BY per.nombre;

-- Propiedades vendidas
SELECT 
    p.codigo_propiedad,
    p.titulo
FROM propiedad p
JOIN estado_propiedad ep
ON p.estado_propiedad_id = ep.estado_propiedad_id
WHERE ep.nombre = 'VENDIDA';

-- Clientes registrados con su ciudad
SELECT 
    per.nombre,
    per.documento,
    c.nombre AS ciudad
FROM cliente cl
JOIN persona per
ON cl.persona_id = per.persona_id
JOIN ciudad c
ON per.ciudad_id = c.ciudad_id;

-- Pagos registrados por usuario
SELECT 
    per.nombre AS registrado_por,
    p.monto,
    p.fecha_pago
FROM pago p
JOIN persona per
ON p.registrado_por = per.persona_id;

-- Contratos con deuda pendiente (usando tu función)
SELECT 
    contrato_id,
    calcular_deuda_pendiente(contrato_id) AS deuda_pendiente
FROM contrato;

-- Comisión que gana un agente por contrato
SELECT 
    contrato_id,
    calcular_comision_agente(contrato_id) AS comision_agente
FROM contrato;

-- Top agentes con más contratos
SELECT 
    per.nombre AS agente,
    COUNT(*) AS total_contratos
FROM contrato c
JOIN agente a
ON c.agente_id = a.persona_id
JOIN persona per
ON a.persona_id = per.persona_id
GROUP BY per.nombre
ORDER BY total_contratos DESC;

/* =========================================================
CONSULTAS AVANZADAS DE ANÁLISIS PARA SISTEMA INMOBILIARIO
Estas consultas permiten obtener métricas útiles para la
toma de decisiones dentro de la inmobiliaria.
========================================================= */


/* =========================================================
1. INGRESOS GENERADOS POR MES
Muestra cuánto dinero ha ingresado la inmobiliaria por mes
a partir de los pagos registrados en el sistema.
========================================================= */

SELECT 
    YEAR(fecha_pago) AS anio,
    MONTH(fecha_pago) AS mes,
    SUM(monto) AS ingresos_totales
FROM pago
GROUP BY YEAR(fecha_pago), MONTH(fecha_pago)
ORDER BY anio, mes;


/* =========================================================
2. RANKING DE AGENTES CON MÁS CONTRATOS GESTIONADOS
Permite identificar cuáles agentes han gestionado más
contratos dentro del sistema.
========================================================= */

SELECT 
    per.nombre AS agente,
    COUNT(*) AS total_contratos
FROM contrato c
JOIN agente a 
    ON c.agente_id = a.persona_id
JOIN persona per 
    ON a.persona_id = per.persona_id
GROUP BY per.nombre
ORDER BY total_contratos DESC;


/* =========================================================
3. CLIENTES CON MÁS CONTRATOS REGISTRADOS
Permite identificar los clientes que más contratos han
realizado dentro del sistema inmobiliario.
========================================================= */

SELECT 
    per.nombre AS cliente,
    COUNT(*) AS total_contratos
FROM contrato_cliente cc
JOIN cliente cl 
    ON cc.cliente_id = cl.persona_id
JOIN persona per 
    ON cl.persona_id = per.persona_id
GROUP BY per.nombre
ORDER BY total_contratos DESC;


/* =========================================================
4. PROPIEDADES QUE GENERAN MÁS INGRESOS
Muestra las propiedades que han generado mayor cantidad
de dinero a través de los pagos de sus contratos.
========================================================= */

SELECT 
    p.codigo_propiedad,
    p.titulo,
    SUM(pg.monto) AS ingresos_generados
FROM contrato c
JOIN propiedad p 
    ON c.propiedad_id = p.propiedad_id
JOIN pago pg 
    ON pg.contrato_id = c.contrato_id
GROUP BY p.propiedad_id
ORDER BY ingresos_generados DESC;


/* =========================================================
5. CONTRATOS CON MAYOR DEUDA PENDIENTE
Utiliza la función calcular_deuda_pendiente() para
identificar contratos con saldo pendiente.
========================================================= */

SELECT 
    contrato_id,
    calcular_deuda_pendiente(contrato_id) AS deuda_pendiente
FROM contrato
ORDER BY deuda_pendiente DESC;


/* =========================================================
6. TOTAL DE PAGOS REALIZADOS POR CADA CLIENTE
Permite identificar cuánto dinero ha pagado cada cliente
sumando todos los pagos de sus contratos.
========================================================= */

SELECT 
    per.nombre AS cliente,
    SUM(pg.monto) AS total_pagado
FROM pago pg
JOIN contrato c 
    ON pg.contrato_id = c.contrato_id
JOIN contrato_cliente cc 
    ON cc.contrato_id = c.contrato_id
JOIN cliente cl 
    ON cc.cliente_id = cl.persona_id
JOIN persona per 
    ON cl.persona_id = per.persona_id
GROUP BY per.nombre
ORDER BY total_pagado DESC;


/* =========================================================
7. AGENTES QUE GENERAN MÁS COMISIÓN
Utiliza la función calcular_comision_agente() para
calcular la comisión generada por cada contrato.
========================================================= */

SELECT 
    per.nombre AS agente,
    SUM(calcular_comision_agente(c.contrato_id)) AS comision_total
FROM contrato c
JOIN agente a 
    ON c.agente_id = a.persona_id
JOIN persona per 
    ON a.persona_id = per.persona_id
GROUP BY per.nombre
ORDER BY comision_total DESC;


/* =========================================================
8. PROPIEDADES SIN CONTRATOS REGISTRADOS
Permite identificar propiedades que aún no han sido
alquiladas o vendidas dentro del sistema.
========================================================= */

SELECT 
    p.propiedad_id,
    p.codigo_propiedad,
    p.titulo
FROM propiedad p
LEFT JOIN contrato c
    ON p.propiedad_id = c.propiedad_id
WHERE c.contrato_id IS NULL;


/* =========================================================
9. PROMEDIO DE VALOR DE PROPIEDADES POR CIUDAD
Permite analizar el mercado inmobiliario de cada ciudad
según el precio promedio de las propiedades registradas.
========================================================= */

SELECT 
    c.nombre AS ciudad,
    AVG(p.precio_publicacion) AS precio_promedio
FROM propiedad p
JOIN ciudad c
    ON p.ciudad_id = c.ciudad_id
GROUP BY c.nombre
ORDER BY precio_promedio DESC;


/* =========================================================
10. CONTRATOS REGISTRADOS POR AÑO
Permite analizar el crecimiento o disminución de contratos
a lo largo del tiempo.
========================================================= */

SELECT 
    YEAR(fecha_inicio) AS anio,
    COUNT(*) AS total_contratos
FROM contrato
GROUP BY YEAR(fecha_inicio)
ORDER BY anio;

