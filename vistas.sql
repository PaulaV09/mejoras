/* =========================================================
VISTAS PARA SISTEMA INMOBILIARIO
Estas vistas permiten generar reportes del sistema sin tener
que escribir consultas complejas cada vez.
========================================================= */


/* =========================================================
VISTA 1
vw_propiedades_disponibles

Muestra todas las propiedades disponibles con su ubicación,
tipo de propiedad y precio de publicación.
========================================================= */

CREATE OR REPLACE VIEW vw_propiedades_disponibles AS
SELECT 
    p.propiedad_id,
    p.titulo,
    p.descripcion,
    tp.nombre AS tipo_propiedad,
    ep.nombre AS estado_propiedad,
    p.precio_publicacion,
    c.nombre AS ciudad,
    pa.nombre AS pais
FROM propiedad p
JOIN tipo_propiedad tp 
    ON p.tipo_propiedad_id = tp.tipo_propiedad_id
JOIN estado_propiedad ep 
    ON p.estado_propiedad_id = ep.estado_propiedad_id
JOIN ciudad c 
    ON p.ciudad_id = c.ciudad_id
JOIN pais pa 
    ON c.pais_id = pa.pais_id
WHERE ep.nombre = 'Disponible';



/* =========================================================
VISTA 2
vw_contratos_detalle

Muestra información completa de contratos incluyendo
cliente, propiedad, agente y estado del contrato.
========================================================= */

CREATE OR REPLACE VIEW vw_contratos_detalle AS
SELECT
    c.contrato_id,
    cl.cliente_id,
    cl.nombre AS cliente,
    p.propiedad_id,
    p.titulo AS propiedad,
    a.agente_id,
    a.nombre AS agente,
    tc.nombre AS tipo_contrato,
    ec.nombre AS estado_contrato,
    c.fecha_inicio,
    c.fecha_fin,
    c.valor_total
FROM contrato c
JOIN contrato_cliente cc 
    ON c.contrato_id = cc.contrato_id
JOIN cliente cl 
    ON cc.cliente_id = cl.cliente_id
JOIN propiedad p 
    ON c.propiedad_id = p.propiedad_id
JOIN propiedad_agente pa 
    ON p.propiedad_id = pa.propiedad_id
JOIN agente a 
    ON pa.agente_id = a.agente_id
JOIN tipo_contrato tc 
    ON c.tipo_contrato_id = tc.tipo_contrato_id
JOIN estado_contrato ec 
    ON c.estado_contrato_id = ec.estado_contrato_id;



/* =========================================================
VISTA 3
vw_ingresos_mensuales

Calcula el total de ingresos por pagos agrupados por año
y mes. Sirve para reportes financieros.
========================================================= */

CREATE OR REPLACE VIEW vw_ingresos_mensuales AS
SELECT
    YEAR(fecha_pago) AS anio,
    MONTH(fecha_pago) AS mes,
    COUNT(*) AS cantidad_pagos,
    SUM(monto) AS total_ingresos
FROM pago
GROUP BY 
    YEAR(fecha_pago),
    MONTH(fecha_pago)
ORDER BY 
    anio DESC,
    mes DESC;



/* =========================================================
VISTA 4
vw_ranking_agentes

Muestra el ranking de agentes según la cantidad de contratos
que han gestionado.
========================================================= */

CREATE OR REPLACE VIEW vw_ranking_agentes AS
SELECT
    a.agente_id,
    a.nombre AS agente,
    COUNT(c.contrato_id) AS total_contratos,
    SUM(c.valor_total) AS valor_total_contratos
FROM agente a
LEFT JOIN propiedad_agente pa
    ON a.agente_id = pa.agente_id
LEFT JOIN propiedad p
    ON pa.propiedad_id = p.propiedad_id
LEFT JOIN contrato c
    ON p.propiedad_id = c.propiedad_id
GROUP BY 
    a.agente_id,
    a.nombre
ORDER BY 
    total_contratos DESC;



/* =========================================================
VISTA 5
vw_deuda_clientes

Muestra cuánto debe cada cliente actualmente basado
en el valor total del contrato menos los pagos realizados.
========================================================= */

CREATE OR REPLACE VIEW vw_deuda_clientes AS
SELECT
    cl.cliente_id,
    cl.nombre AS cliente,
    c.contrato_id,
    c.valor_total,
    IFNULL(SUM(pg.monto),0) AS total_pagado,
    (c.valor_total - IFNULL(SUM(pg.monto),0)) AS deuda_pendiente
FROM cliente cl
JOIN contrato_cliente cc
    ON cl.cliente_id = cc.cliente_id
JOIN contrato c
    ON cc.contrato_id = c.contrato_id
LEFT JOIN pago pg
    ON c.contrato_id = pg.contrato_id
GROUP BY
    cl.cliente_id,
    cl.nombre,
    c.contrato_id,
    c.valor_total;

    