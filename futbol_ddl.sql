-- ================================================================
--  SISTEMA DE VENTA DE BOLETOS DE FÚTBOL
--  DDL — Creación de tablas y relaciones
--  Motor: PostgreSQL
-- ================================================================


-- ----------------------------------------------------------------
--  1. AFICIONADOS
--     Entidad catálogo: personas que compran boletos
-- ----------------------------------------------------------------
CREATE TABLE aficionados (
    nombre_completo  VARCHAR(150) NOT NULL,
    email            VARCHAR(150) NOT NULL,
    telefono         VARCHAR(20),
    ciudad_origen    VARCHAR(100) NOT NULL,
    fecha_registro   DATE         NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT pk_aficionados PRIMARY KEY (email)
);


-- ----------------------------------------------------------------
--  2. EQUIPOS
--     Entidad catálogo: clubes de fútbol
-- ----------------------------------------------------------------
CREATE TABLE equipos (
    nombre_club      VARCHAR(100) NOT NULL,
    anio_fundacion   INT          NOT NULL,
    colores          VARCHAR(80)  NOT NULL,
    pais             VARCHAR(80)  NOT NULL,
    CONSTRAINT pk_equipos PRIMARY KEY (nombre_club)
);


-- ----------------------------------------------------------------
--  3. ESTADIOS
--     Entidad catálogo: recintos donde se juegan los partidos
-- ----------------------------------------------------------------
CREATE TABLE estadios (
    nombre_estadio   VARCHAR(100) NOT NULL,
    ciudad           VARCHAR(100) NOT NULL,
    capacidad_total  INT          NOT NULL,
    pais             VARCHAR(80)  NOT NULL,
    CONSTRAINT pk_estadios PRIMARY KEY (nombre_estadio)
);


-- ----------------------------------------------------------------
--  4. SECCIONES
--     Entidad catálogo: zonas dentro de cada estadio
--     Relación N:1 con ESTADIOS (producto cartesiano estadio-zona)
-- ----------------------------------------------------------------
CREATE TABLE secciones (
    nombre_seccion   VARCHAR(80)  NOT NULL,
    nombre_estadio   VARCHAR(100) NOT NULL,
    capacidad        INT          NOT NULL,
    precio_base      DECIMAL(8,2) NOT NULL,
    CONSTRAINT pk_secciones
        PRIMARY KEY (nombre_seccion, nombre_estadio),
    CONSTRAINT fk_secciones_estadio
        FOREIGN KEY (nombre_estadio)
        REFERENCES estadios (nombre_estadio)
        ON UPDATE CASCADE ON DELETE RESTRICT
);


-- ----------------------------------------------------------------
--  5. PARTIDOS
--     Entidad puente (producto cartesiano): EQUIPOS × EQUIPOS × tiempo
--     Rompe la relación M:N entre equipos (local vs visitante)
-- ----------------------------------------------------------------
CREATE TABLE partidos (
    equipo_local      VARCHAR(100) NOT NULL,
    equipo_visitante  VARCHAR(100) NOT NULL,
    fecha_hora        TIMESTAMP    NOT NULL,
    nombre_estadio    VARCHAR(100) NOT NULL,
    goles_local       INT                   DEFAULT NULL,
    goles_visitante   INT                   DEFAULT NULL,
    fase              VARCHAR(60)  NOT NULL,  -- 'Liga', 'Champions', 'Copa', etc.
    CONSTRAINT pk_partidos
        PRIMARY KEY (equipo_local, equipo_visitante, fecha_hora),
    CONSTRAINT fk_partidos_local
        FOREIGN KEY (equipo_local)
        REFERENCES equipos (nombre_club)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_partidos_visitante
        FOREIGN KEY (equipo_visitante)
        REFERENCES equipos (nombre_club)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_partidos_estadio
        FOREIGN KEY (nombre_estadio)
        REFERENCES estadios (nombre_estadio)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_equipos_distintos
        CHECK (equipo_local <> equipo_visitante)
);


-- ----------------------------------------------------------------
--  6. BOLETOS  ← TABLA TRANSACCIONAL (objetivo: 100 000+ filas)
--     Registra cada compra individual de un boleto.
--     Combina FK de: AFICIONADOS, PARTIDOS y SECCIONES
-- ----------------------------------------------------------------
CREATE TABLE boletos (
    id_boleto         SERIAL       NOT NULL,
    -- FK → PARTIDOS (clave compuesta)
    equipo_local      VARCHAR(100) NOT NULL,
    equipo_visitante  VARCHAR(100) NOT NULL,
    fecha_hora        TIMESTAMP    NOT NULL,
    -- FK → SECCIONES (clave compuesta)
    nombre_seccion    VARCHAR(80)  NOT NULL,
    nombre_estadio    VARCHAR(100) NOT NULL,
    -- FK → AFICIONADOS
    email_aficionado  VARCHAR(150) NOT NULL,
    -- Datos propios del boleto
    fecha_compra      TIMESTAMP    NOT NULL DEFAULT NOW(),
    precio_pagado     DECIMAL(8,2) NOT NULL,
    metodo_pago       VARCHAR(40)  NOT NULL,  -- 'tarjeta','efectivo','transferencia','app'
    asiento           VARCHAR(20)  NOT NULL,  -- ej: 'F12-034'
    estado            VARCHAR(20)  NOT NULL DEFAULT 'válido',
                                              -- 'válido','usado','cancelado','reembolsado'
    CONSTRAINT pk_boletos
        PRIMARY KEY (id_boleto),
    CONSTRAINT fk_boletos_partido
        FOREIGN KEY (equipo_local, equipo_visitante, fecha_hora)
        REFERENCES partidos (equipo_local, equipo_visitante, fecha_hora)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_boletos_seccion
        FOREIGN KEY (nombre_seccion, nombre_estadio)
        REFERENCES secciones (nombre_seccion, nombre_estadio)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_boletos_aficionado
        FOREIGN KEY (email_aficionado)
        REFERENCES aficionados (email)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_precio_positivo
        CHECK (precio_pagado > 0),
    CONSTRAINT chk_estado_valido
        CHECK (estado IN ('válido','usado','cancelado','reembolsado')),
    CONSTRAINT chk_metodo_pago_valido
        CHECK (metodo_pago IN ('tarjeta','efectivo','transferencia','app'))
);


-- ================================================================
--  ÍNDICES — mejoran los JOINs y las consultas analíticas
-- ================================================================

-- Boletos: búsqueda por partido
CREATE INDEX idx_boletos_partido
    ON boletos (equipo_local, equipo_visitante, fecha_hora);

-- Boletos: búsqueda por aficionado
CREATE INDEX idx_boletos_aficionado
    ON boletos (email_aficionado);

-- Boletos: búsqueda por sección
CREATE INDEX idx_boletos_seccion
    ON boletos (nombre_seccion, nombre_estadio);

-- Boletos: búsqueda por fecha de compra (series de tiempo)
CREATE INDEX idx_boletos_fecha_compra
    ON boletos (fecha_compra);

-- Partidos: búsqueda por estadio y fecha
CREATE INDEX idx_partidos_estadio_fecha
    ON partidos (nombre_estadio, fecha_hora);

-- Partidos: búsqueda por fase
CREATE INDEX idx_partidos_fase
    ON partidos (fase);


-- ================================================================
--  FIN DEL DDL
-- ================================================================
