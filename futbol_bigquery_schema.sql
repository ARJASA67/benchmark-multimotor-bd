-- ================================================================
--  GOOGLE BIGQUERY — ESQUEMA DE TABLAS
--  Sistema de Venta de Boletos de Fútbol
--  Dataset sugerido: futbol_tickets
-- ================================================================
--
--  CÓMO EJECUTAR:
--    1. Crear el dataset primero:
--       bq mk --dataset --location=US tu_proyecto:futbol_tickets
--    2. Ejecutar este DDL en BigQuery Console o con bq CLI:
--       bq query --use_legacy_sql=false < futbol_bigquery_schema.sql
--    3. Cargar datos con:
--       bq load --source_format=NEWLINE_DELIMITED_JSON \
--               tu_proyecto:futbol_tickets.boletos \
--               bq_boletos.ndjson
-- ================================================================


-- ================================================================
--  TABLA: aficionados
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.aficionados` (
    nombre_completo STRING    NOT NULL,
    email           STRING    NOT NULL,
    telefono        STRING,
    ciudad_origen   STRING    NOT NULL,
    fecha_registro  DATE      NOT NULL
)
OPTIONS (
    description = "Catálogo de aficionados compradores de boletos"
);

-- ================================================================
--  TABLA: equipos
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.equipos` (
    nombre_club     STRING    NOT NULL,
    anio_fundacion  INT64     NOT NULL,
    colores         STRING    NOT NULL,
    pais            STRING    NOT NULL
)
OPTIONS (
    description = "Catálogo de equipos de fútbol"
);

-- ================================================================
--  TABLA: estadios
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.estadios` (
    nombre_estadio  STRING    NOT NULL,
    ciudad          STRING    NOT NULL,
    capacidad_total INT64     NOT NULL,
    pais            STRING    NOT NULL
)
OPTIONS (
    description = "Catálogo de estadios"
);

-- ================================================================
--  TABLA: secciones
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.secciones` (
    nombre_seccion  STRING    NOT NULL,
    nombre_estadio  STRING    NOT NULL,
    capacidad       INT64     NOT NULL,
    precio_base     FLOAT64   NOT NULL
)
OPTIONS (
    description = "Zonas o secciones dentro de cada estadio"
);

-- ================================================================
--  TABLA: partidos
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.partidos` (
    equipo_local      STRING    NOT NULL,
    equipo_visitante  STRING    NOT NULL,
    fecha_hora        DATETIME  NOT NULL,
    nombre_estadio    STRING    NOT NULL,
    goles_local       INT64,
    goles_visitante   INT64,
    fase              STRING    NOT NULL
)
PARTITION BY DATE(fecha_hora)
OPTIONS (
    description        = "Partidos jugados o programados",
    partition_expiration_days = NULL
);

-- ================================================================
--  TABLA: boletos  ← TABLA TRANSACCIONAL PRINCIPAL
--  Particionada por fecha_compra para queries de series de tiempo
--  Clusterizada para optimizar JOINs frecuentes
-- ================================================================
CREATE OR REPLACE TABLE `futbol_tickets.boletos` (
    equipo_local      STRING    NOT NULL,
    equipo_visitante  STRING    NOT NULL,
    fecha_hora        DATETIME  NOT NULL,
    nombre_seccion    STRING    NOT NULL,
    nombre_estadio    STRING    NOT NULL,
    email_aficionado  STRING    NOT NULL,
    fecha_compra      DATETIME  NOT NULL,
    precio_pagado     FLOAT64   NOT NULL,
    metodo_pago       STRING    NOT NULL,
    asiento           STRING    NOT NULL,
    estado            STRING    NOT NULL
)
PARTITION BY DATE(fecha_compra)
CLUSTER BY nombre_estadio, equipo_local, estado
OPTIONS (
    description                = "Tabla transaccional de venta de boletos",
    partition_expiration_days  = NULL,
    require_partition_filter   = FALSE
);


-- ================================================================
--  COMANDOS DE CARGA DESDE ARCHIVOS NDJSON
--  (ejecutar desde terminal con gcloud SDK instalado)
-- ================================================================

-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.aficionados  bq_aficionados.ndjson
--
-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.equipos      bq_equipos.ndjson
--
-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.estadios     bq_estadios.ndjson
--
-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.secciones    bq_secciones.ndjson
--
-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.partidos     bq_partidos.ndjson
--
-- bq load --source_format=NEWLINE_DELIMITED_JSON \
--         --replace \
--         futbol_tickets.boletos      bq_boletos.ndjson


-- ================================================================
--  VISTAS PARA DASHBOARD
-- ================================================================

-- Vista 1: Boletos por mes y año (series de tiempo para gráfica de barras)
CREATE OR REPLACE VIEW `futbol_tickets.v_boletos_por_mes` AS
SELECT
    FORMAT_DATETIME('%Y-%m', fecha_compra)   AS anio_mes,
    EXTRACT(YEAR  FROM fecha_compra)         AS anio,
    EXTRACT(MONTH FROM fecha_compra)         AS mes,
    nombre_estadio,
    fase_partido,
    COUNT(*)                                 AS total_boletos,
    SUM(precio_pagado)                       AS ingresos_totales,
    AVG(precio_pagado)                       AS precio_promedio
FROM (
    SELECT b.*, p.fase AS fase_partido
    FROM `futbol_tickets.boletos` b
    JOIN `futbol_tickets.partidos` p
      ON  b.equipo_local     = p.equipo_local
      AND b.equipo_visitante = p.equipo_visitante
      AND b.fecha_hora       = p.fecha_hora
)
GROUP BY 1, 2, 3, 4, 5;

-- Vista 2: Top 10 estadios por ingresos
CREATE OR REPLACE VIEW `futbol_tickets.v_top10_estadios` AS
SELECT
    b.nombre_estadio,
    e.ciudad,
    e.pais,
    e.capacidad_total,
    COUNT(*)           AS boletos_vendidos,
    SUM(b.precio_pagado) AS ingresos_totales,
    ROUND(SUM(b.precio_pagado) / e.capacidad_total, 2) AS ingreso_por_asiento
FROM `futbol_tickets.boletos`   b
JOIN `futbol_tickets.estadios`  e ON b.nombre_estadio = e.nombre_estadio
GROUP BY 1, 2, 3, 4
ORDER BY ingresos_totales DESC
LIMIT 10;

-- Vista 3: Top 10 aficionados por gasto
CREATE OR REPLACE VIEW `futbol_tickets.v_top10_aficionados` AS
SELECT
    b.email_aficionado,
    a.nombre_completo,
    a.ciudad_origen,
    COUNT(*)              AS boletos_comprados,
    SUM(b.precio_pagado)  AS gasto_total,
    AVG(b.precio_pagado)  AS gasto_promedio
FROM `futbol_tickets.boletos`     b
JOIN `futbol_tickets.aficionados` a ON b.email_aficionado = a.email
GROUP BY 1, 2, 3
ORDER BY gasto_total DESC
LIMIT 10;

-- Vista 4: Ingresos comparativos por fase de competición
CREATE OR REPLACE VIEW `futbol_tickets.v_ingresos_por_fase` AS
SELECT
    p.fase,
    COUNT(DISTINCT CONCAT(p.equipo_local,'|',p.equipo_visitante,'|',
                           CAST(p.fecha_hora AS STRING))) AS num_partidos,
    COUNT(b.email_aficionado)     AS total_boletos,
    SUM(b.precio_pagado)          AS ingresos_totales,
    AVG(b.precio_pagado)          AS precio_promedio,
    MAX(b.precio_pagado)          AS precio_maximo
FROM `futbol_tickets.partidos` p
JOIN `futbol_tickets.boletos`  b
  ON  b.equipo_local     = p.equipo_local
  AND b.equipo_visitante = p.equipo_visitante
  AND b.fecha_hora       = p.fecha_hora
GROUP BY 1
ORDER BY ingresos_totales DESC;

-- Vista 5: Distribución por método de pago
CREATE OR REPLACE VIEW `futbol_tickets.v_metodos_pago` AS
SELECT
    metodo_pago,
    COUNT(*)                                       AS total_transacciones,
    SUM(precio_pagado)                             AS monto_total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_transacciones
FROM `futbol_tickets.boletos`
GROUP BY 1
ORDER BY total_transacciones DESC;


-- ================================================================
--  CONSULTAS ANALÍTICAS PARA DASHBOARD (con medición de tiempo)
-- ================================================================

-- Q1. Barras dobles: boletos e ingresos mes a mes (últimos 2 años)
SELECT
    anio_mes,
    anio,
    mes,
    SUM(total_boletos)    AS boletos,
    SUM(ingresos_totales) AS ingresos
FROM `futbol_tickets.v_boletos_por_mes`
WHERE anio >= EXTRACT(YEAR FROM CURRENT_DATE()) - 2
GROUP BY 1, 2, 3
ORDER BY 1;

-- Q2. Top 10 estadios por ingresos (gráfica de Pay)
SELECT nombre_estadio, ciudad, ingresos_totales, boletos_vendidos
FROM `futbol_tickets.v_top10_estadios`;

-- Q3. Top 10 aficionados (gráfica de Pay)
SELECT nombre_completo, ciudad_origen, gasto_total, boletos_comprados
FROM `futbol_tickets.v_top10_aficionados`;

-- Q4. Ingresos por fase (gráfica de barras)
SELECT fase, num_partidos, total_boletos, ingresos_totales, precio_promedio
FROM `futbol_tickets.v_ingresos_por_fase`;

-- Q5. Ingresos por país del estadio
SELECT
    e.pais,
    COUNT(b.email_aficionado)  AS boletos_vendidos,
    SUM(b.precio_pagado)       AS ingresos_totales
FROM `futbol_tickets.boletos`  b
JOIN `futbol_tickets.estadios` e ON b.nombre_estadio = e.nombre_estadio
GROUP BY 1
ORDER BY ingresos_totales DESC;


-- ================================================================
--  FIN DEL ARCHIVO
-- ================================================================
