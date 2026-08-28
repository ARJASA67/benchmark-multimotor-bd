// ================================================================
//  NEO4J — ESQUEMA, CONSTRAINTS, ÍNDICES Y CARGA DE DATOS
//  Sistema de Venta de Boletos de Fútbol
//  Versión: Neo4j 5.x (Community o Enterprise)
// ================================================================
//
//  CÓMO EJECUTAR:
//    cypher-shell -u neo4j -p <password> -f futbol_neo4j_schema.cypher
//  O pegar bloque a bloque en Neo4j Browser / Aura
// ================================================================


// ================================================================
//  PASO 1 — LIMPIAR BASE (solo desarrollo)
// ================================================================
MATCH (n) DETACH DELETE n;


// ================================================================
//  PASO 2 — CONSTRAINTS (garantizan unicidad, crean índice implícito)
// ================================================================

CREATE CONSTRAINT constraint_aficionado_email IF NOT EXISTS
  FOR (a:Aficionado) REQUIRE a.email IS UNIQUE;

CREATE CONSTRAINT constraint_equipo_nombre IF NOT EXISTS
  FOR (e:Equipo) REQUIRE e.nombre_club IS UNIQUE;

CREATE CONSTRAINT constraint_estadio_nombre IF NOT EXISTS
  FOR (s:Estadio) REQUIRE s.nombre_estadio IS UNIQUE;

CREATE CONSTRAINT constraint_partido_key IF NOT EXISTS
  FOR (p:Partido) REQUIRE p.partido_key IS UNIQUE;

CREATE CONSTRAINT constraint_boleto_key IF NOT EXISTS
  FOR (b:Boleto) REQUIRE b.boleto_key IS UNIQUE;


// ================================================================
//  PASO 3 — ÍNDICES ADICIONALES
// ================================================================

CREATE INDEX idx_boleto_estado   IF NOT EXISTS FOR (b:Boleto)  ON (b.estado);
CREATE INDEX idx_boleto_fecha    IF NOT EXISTS FOR (b:Boleto)  ON (b.fecha_compra);
CREATE INDEX idx_boleto_metodo   IF NOT EXISTS FOR (b:Boleto)  ON (b.metodo_pago);
CREATE INDEX idx_partido_fase    IF NOT EXISTS FOR (p:Partido) ON (p.fase);
CREATE INDEX idx_partido_fecha   IF NOT EXISTS FOR (p:Partido) ON (p.fecha_hora);
CREATE INDEX idx_seccion_nombre  IF NOT EXISTS FOR (s:Seccion) ON (s.nombre_seccion);
CREATE INDEX idx_equipo_pais     IF NOT EXISTS FOR (e:Equipo)  ON (e.pais);
CREATE INDEX idx_estadio_ciudad  IF NOT EXISTS FOR (s:Estadio) ON (s.ciudad);


// ================================================================
//  PASO 4 — CREAR NODOS CATÁLOGO
//  (ejecutar antes de cargar el JSON con el script Python)
// ================================================================

// ---- Equipos ----
MERGE (:Equipo {nombre_club: 'FC Barcelona',        anio_fundacion: 1899, colores: 'Azul y Grana',         pais: 'España'});
MERGE (:Equipo {nombre_club: 'Real Madrid CF',      anio_fundacion: 1902, colores: 'Blanco',               pais: 'España'});
MERGE (:Equipo {nombre_club: 'Manchester City',     anio_fundacion: 1880, colores: 'Celeste y Blanco',     pais: 'Inglaterra'});
MERGE (:Equipo {nombre_club: 'Liverpool FC',        anio_fundacion: 1892, colores: 'Rojo',                 pais: 'Inglaterra'});
MERGE (:Equipo {nombre_club: 'Paris Saint-Germain', anio_fundacion: 1970, colores: 'Azul, Rojo y Blanco',  pais: 'Francia'});
MERGE (:Equipo {nombre_club: 'Bayern Munich',       anio_fundacion: 1900, colores: 'Rojo y Blanco',        pais: 'Alemania'});
MERGE (:Equipo {nombre_club: 'Juventus FC',         anio_fundacion: 1897, colores: 'Blanco y Negro',       pais: 'Italia'});
MERGE (:Equipo {nombre_club: 'AC Milan',            anio_fundacion: 1899, colores: 'Rojo y Negro',         pais: 'Italia'});
MERGE (:Equipo {nombre_club: 'Arsenal FC',          anio_fundacion: 1886, colores: 'Rojo y Blanco',        pais: 'Inglaterra'});
MERGE (:Equipo {nombre_club: 'Chelsea FC',          anio_fundacion: 1905, colores: 'Azul',                 pais: 'Inglaterra'});
MERGE (:Equipo {nombre_club: 'Atlético de Madrid',  anio_fundacion: 1903, colores: 'Rojo y Blanco',        pais: 'España'});
MERGE (:Equipo {nombre_club: 'Borussia Dortmund',   anio_fundacion: 1909, colores: 'Amarillo y Negro',     pais: 'Alemania'});
MERGE (:Equipo {nombre_club: 'Inter Milan',         anio_fundacion: 1908, colores: 'Azul y Negro',         pais: 'Italia'});
MERGE (:Equipo {nombre_club: 'Tottenham Hotspur',   anio_fundacion: 1882, colores: 'Blanco',               pais: 'Inglaterra'});
MERGE (:Equipo {nombre_club: 'AS Roma',             anio_fundacion: 1927, colores: 'Rojo y Amarillo',      pais: 'Italia'});
MERGE (:Equipo {nombre_club: 'Sevilla FC',          anio_fundacion: 1890, colores: 'Blanco',               pais: 'España'});
MERGE (:Equipo {nombre_club: 'Olympique Lyon',      anio_fundacion: 1950, colores: 'Azul y Rojo',          pais: 'Francia'});
MERGE (:Equipo {nombre_club: 'Porto FC',            anio_fundacion: 1893, colores: 'Azul y Blanco',        pais: 'Portugal'});
MERGE (:Equipo {nombre_club: 'Ajax Amsterdam',      anio_fundacion: 1900, colores: 'Rojo y Blanco',        pais: 'Países Bajos'});
MERGE (:Equipo {nombre_club: 'Benfica',             anio_fundacion: 1904, colores: 'Rojo',                 pais: 'Portugal'});

// ---- Estadios ----
MERGE (:Estadio {nombre_estadio: 'Spotify Camp Nou',      ciudad: 'Barcelona',  capacidad_total: 99354, pais: 'España'});
MERGE (:Estadio {nombre_estadio: 'Santiago Bernabeu',     ciudad: 'Madrid',     capacidad_total: 81044, pais: 'España'});
MERGE (:Estadio {nombre_estadio: 'Etihad Stadium',        ciudad: 'Manchester', capacidad_total: 53400, pais: 'Inglaterra'});
MERGE (:Estadio {nombre_estadio: 'Anfield',               ciudad: 'Liverpool',  capacidad_total: 53394, pais: 'Inglaterra'});
MERGE (:Estadio {nombre_estadio: 'Parc des Princes',      ciudad: 'París',      capacidad_total: 47929, pais: 'Francia'});
MERGE (:Estadio {nombre_estadio: 'Allianz Arena',         ciudad: 'Múnich',     capacidad_total: 75000, pais: 'Alemania'});
MERGE (:Estadio {nombre_estadio: 'Allianz Stadium',       ciudad: 'Turín',      capacidad_total: 41507, pais: 'Italia'});
MERGE (:Estadio {nombre_estadio: 'San Siro',              ciudad: 'Milán',      capacidad_total: 75923, pais: 'Italia'});
MERGE (:Estadio {nombre_estadio: 'Emirates Stadium',      ciudad: 'Londres',    capacidad_total: 60704, pais: 'Inglaterra'});
MERGE (:Estadio {nombre_estadio: 'Stamford Bridge',       ciudad: 'Londres',    capacidad_total: 40834, pais: 'Inglaterra'});
MERGE (:Estadio {nombre_estadio: 'Wanda Metropolitano',   ciudad: 'Madrid',     capacidad_total: 68456, pais: 'España'});
MERGE (:Estadio {nombre_estadio: 'Signal Iduna Park',     ciudad: 'Dortmund',   capacidad_total: 81365, pais: 'Alemania'});
MERGE (:Estadio {nombre_estadio: 'Giuseppe Meazza',       ciudad: 'Milán',      capacidad_total: 75923, pais: 'Italia'});
MERGE (:Estadio {nombre_estadio: 'Tottenham Hotspur Std', ciudad: 'Londres',    capacidad_total: 62850, pais: 'Inglaterra'});
MERGE (:Estadio {nombre_estadio: 'Estadio Olímpico Roma', ciudad: 'Roma',       capacidad_total: 70634, pais: 'Italia'});
MERGE (:Estadio {nombre_estadio: 'Ramón Sánchez-Pizjuán',ciudad: 'Sevilla',    capacidad_total: 43883, pais: 'España'});
MERGE (:Estadio {nombre_estadio: 'Groupama Stadium',      ciudad: 'Lyon',       capacidad_total: 59186, pais: 'Francia'});
MERGE (:Estadio {nombre_estadio: 'Estádio do Dragão',     ciudad: 'Porto',      capacidad_total: 50033, pais: 'Portugal'});
MERGE (:Estadio {nombre_estadio: 'Johan Cruyff Arena',    ciudad: 'Ámsterdam',  capacidad_total: 55865, pais: 'Países Bajos'});
MERGE (:Estadio {nombre_estadio: 'Estádio da Luz',        ciudad: 'Lisboa',     capacidad_total: 64642, pais: 'Portugal'});

// ---- Relaciones Equipo -[:TIENE_SEDE_EN]-> Estadio ----
MATCH (e:Equipo {nombre_club:'FC Barcelona'}),        (s:Estadio {nombre_estadio:'Spotify Camp Nou'})      MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Real Madrid CF'}),      (s:Estadio {nombre_estadio:'Santiago Bernabeu'})     MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Manchester City'}),     (s:Estadio {nombre_estadio:'Etihad Stadium'})        MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Liverpool FC'}),        (s:Estadio {nombre_estadio:'Anfield'})               MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Paris Saint-Germain'}), (s:Estadio {nombre_estadio:'Parc des Princes'})      MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Bayern Munich'}),       (s:Estadio {nombre_estadio:'Allianz Arena'})         MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Juventus FC'}),         (s:Estadio {nombre_estadio:'Allianz Stadium'})       MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'AC Milan'}),            (s:Estadio {nombre_estadio:'San Siro'})              MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Arsenal FC'}),          (s:Estadio {nombre_estadio:'Emirates Stadium'})      MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Chelsea FC'}),          (s:Estadio {nombre_estadio:'Stamford Bridge'})       MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Atlético de Madrid'}),  (s:Estadio {nombre_estadio:'Wanda Metropolitano'})   MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Borussia Dortmund'}),   (s:Estadio {nombre_estadio:'Signal Iduna Park'})     MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Inter Milan'}),         (s:Estadio {nombre_estadio:'Giuseppe Meazza'})       MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Tottenham Hotspur'}),   (s:Estadio {nombre_estadio:'Tottenham Hotspur Std'}) MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'AS Roma'}),             (s:Estadio {nombre_estadio:'Estadio Olímpico Roma'}) MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Sevilla FC'}),          (s:Estadio {nombre_estadio:'Ramón Sánchez-Pizjuán'})MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Olympique Lyon'}),      (s:Estadio {nombre_estadio:'Groupama Stadium'})      MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Porto FC'}),            (s:Estadio {nombre_estadio:'Estádio do Dragão'})     MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Ajax Amsterdam'}),      (s:Estadio {nombre_estadio:'Johan Cruyff Arena'})    MERGE (e)-[:TIENE_SEDE_EN]->(s);
MATCH (e:Equipo {nombre_club:'Benfica'}),             (s:Estadio {nombre_estadio:'Estádio da Luz'})        MERGE (e)-[:TIENE_SEDE_EN]->(s);


// ================================================================
//  PASO 5 — SCRIPT PYTHON PARA CARGA MASIVA DESDE JSON
//  (ejecutar después de correr este archivo Cypher)
// ================================================================
//
//  pip install neo4j
//
//  Script: futbol_neo4j_load.py (ver contenido abajo en comentario)
//
// ------------------------------------------------------------------
// SCRIPT PYTHON DE CARGA (guardar como futbol_neo4j_load.py):
// ------------------------------------------------------------------
//
//  from neo4j import GraphDatabase
//  import json, time
//
//  URI      = "bolt://localhost:7687"
//  USER     = "neo4j"
//  PASSWORD = "tu_password"
//  JSON_FILE = "futbol_neo4j.json"
//
//  driver = GraphDatabase.driver(URI, auth=(USER, PASSWORD))
//
//  with open(JSON_FILE, encoding="utf-8") as f:
//      data = json.load(f)
//
//  def load_batch(tx, query, batch):
//      tx.run(query, batch=batch)
//
//  BATCH = 500
//
//  # Aficionados
//  nodos = data["nodos"]["Aficionado"]
//  q = """UNWIND $batch AS row
//         MERGE (a:Aficionado {email: row.email})
//         SET a.nombre_completo = row.nombre_completo,
//             a.telefono        = row.telefono,
//             a.ciudad_origen   = row.ciudad_origen,
//             a.fecha_registro  = row.fecha_registro"""
//  with driver.session() as s:
//      for i in range(0, len(nodos), BATCH):
//          s.execute_write(load_batch, q, nodos[i:i+BATCH])
//  print(f"Aficionados: {len(nodos):,}")
//
//  # Partidos
//  nodos = data["nodos"]["Partido"]
//  q = """UNWIND $batch AS row
//         MERGE (p:Partido {partido_key: row.equipo_local + '|' + row.equipo_visitante + '|' + row.fecha_hora})
//         SET p.equipo_local     = row.equipo_local,
//             p.equipo_visitante = row.equipo_visitante,
//             p.fecha_hora       = row.fecha_hora,
//             p.nombre_estadio   = row.nombre_estadio,
//             p.goles_local      = row.goles_local,
//             p.goles_visitante  = row.goles_visitante,
//             p.fase             = row.fase"""
//  with driver.session() as s:
//      for i in range(0, len(nodos), BATCH):
//          s.execute_write(load_batch, q, nodos[i:i+BATCH])
//  print(f"Partidos: {len(nodos):,}")
//
//  # Boletos
//  nodos = data["nodos"]["Boleto"]
//  q = """UNWIND $batch AS row
//         MERGE (b:Boleto {boleto_key: row._partido_key + '|' + row.asiento})
//         SET b.fecha_compra  = row.fecha_compra,
//             b.precio_pagado = row.precio_pagado,
//             b.metodo_pago   = row.metodo_pago,
//             b.asiento       = row.asiento,
//             b.estado        = row.estado"""
//  with driver.session() as s:
//      for i in range(0, len(nodos), BATCH):
//          s.execute_write(load_batch, q, nodos[i:i+BATCH])
//  print(f"Boletos: {len(nodos):,}")
//
//  # Relaciones JUEGA_COMO_LOCAL / VISITANTE
//  rels = data["relaciones"]["JUEGA_COMO_LOCAL"]
//  q = """UNWIND $batch AS row
//         MATCH (e:Equipo  {nombre_club:  row.equipo}),
//               (p:Partido {partido_key:  row.partido})
//         MERGE (e)-[:JUEGA_COMO_LOCAL]->(p)"""
//  with driver.session() as s:
//      for i in range(0, len(rels), BATCH):
//          s.execute_write(load_batch, q, rels[i:i+BATCH])
//
//  rels = data["relaciones"]["JUEGA_COMO_VISITANTE"]
//  q = """UNWIND $batch AS row
//         MATCH (e:Equipo  {nombre_club: row.equipo}),
//               (p:Partido {partido_key: row.partido})
//         MERGE (e)-[:JUEGA_COMO_VISITANTE]->(p)"""
//  with driver.session() as s:
//      for i in range(0, len(rels), BATCH):
//          s.execute_write(load_batch, q, rels[i:i+BATCH])
//
//  # Relaciones SE_JUEGA_EN
//  rels = data["relaciones"]["SE_JUEGA_EN"]
//  q = """UNWIND $batch AS row
//         MATCH (p:Partido {partido_key:    row.partido}),
//               (s:Estadio {nombre_estadio: row.estadio})
//         MERGE (p)-[:SE_JUEGA_EN]->(s)"""
//  with driver.session() as s:
//      for i in range(0, len(rels), BATCH):
//          s.execute_write(load_batch, q, rels[i:i+BATCH])
//
//  # Relaciones COMPRO / ES_PARA_PARTIDO / EN_SECCION
//  rels_c = data["relaciones"]["COMPRO"]
//  q = """UNWIND $batch AS row
//         MATCH (a:Aficionado {email:      row.email}),
//               (b:Boleto     {boleto_key: row.boleto_key})
//         MERGE (a)-[:COMPRO]->(b)"""
//  with driver.session() as s:
//      for i in range(0, len(rels_c), BATCH):
//          s.execute_write(load_batch, q, rels_c[i:i+BATCH])
//
//  rels_p = data["relaciones"]["ES_PARA_PARTIDO"]
//  q = """UNWIND $batch AS row
//         MATCH (b:Boleto  {boleto_key:  row.boleto_key}),
//               (p:Partido {partido_key: row.partido})
//         MERGE (b)-[:ES_PARA_PARTIDO]->(p)"""
//  with driver.session() as s:
//      for i in range(0, len(rels_p), BATCH):
//          s.execute_write(load_batch, q, rels_p[i:i+BATCH])
//
//  driver.close()
//  print("Carga Neo4j completada.")


// ================================================================
//  CONSULTAS CYPHER DE EJEMPLO
// ================================================================

// Q1. Aficionado con todos sus boletos y partidos (4 saltos)
MATCH (a:Aficionado)-[:COMPRO]->(b:Boleto)-[:ES_PARA_PARTIDO]->(p:Partido)
      <-[:JUEGA_COMO_LOCAL]-(eq:Equipo)
WHERE a.email = 'carlos.lopez@email.com'
RETURN a.nombre_completo, b.precio_pagado, b.estado,
       p.fecha_hora, p.fase, eq.nombre_club
LIMIT 20;

// Q2. Ruta completa: Aficionado → Boleto → Partido → Estadio → País
MATCH (a:Aficionado)-[:COMPRO]->(b:Boleto)-[:ES_PARA_PARTIDO]->
      (p:Partido)-[:SE_JUEGA_EN]->(s:Estadio)
RETURN a.ciudad_origen, b.precio_pagado, p.fase, s.nombre_estadio, s.pais
LIMIT 25;

// Q3. Top 10 equipos que más ingresos generan como local
MATCH (eq:Equipo)-[:JUEGA_COMO_LOCAL]->(p:Partido)<-[:ES_PARA_PARTIDO]-(b:Boleto)
RETURN eq.nombre_club AS equipo,
       SUM(b.precio_pagado) AS ingresos_total,
       COUNT(b) AS boletos_vendidos
ORDER BY ingresos_total DESC
LIMIT 10;

// Q4. Grafo de rivales (equipos que se han enfrentado)
MATCH (a:Equipo)-[:JUEGA_COMO_LOCAL]->(p:Partido)<-[:JUEGA_COMO_VISITANTE]-(b:Equipo)
RETURN DISTINCT a.nombre_club AS local, b.nombre_club AS visitante, p.fase
ORDER BY p.fase, a.nombre_club
LIMIT 30;

// Q5. Estadios con mayor ingreso total (traversal 4 niveles)
MATCH (eq:Equipo)-[:JUEGA_COMO_LOCAL]->(p:Partido)-[:SE_JUEGA_EN]->(s:Estadio)
      <-[:TIENE_SEDE_EN]-(eq)
MATCH (p)<-[:ES_PARA_PARTIDO]-(b:Boleto)
RETURN s.nombre_estadio, s.ciudad,
       SUM(b.precio_pagado) AS ingresos,
       COUNT(b) AS boletos
ORDER BY ingresos DESC;

// ================================================================
//  FIN DEL ARCHIVO
// ================================================================
