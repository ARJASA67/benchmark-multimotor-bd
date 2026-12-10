# Benchmark de cinco paradigmas de bases de datos

Comparación empírica de **cinco modelos de almacenamiento distintos** implementando el mismo
dominio: un sistema de venta de boletos para una liga de fútbol. Cada motor recibe el mismo
esquema conceptual, la misma carga de ~250,000 registros y cinco consultas equivalentes.

El objetivo no es coronar un ganador, sino mostrar **cuándo conviene cada paradigma**.

---

## Motores comparados

| Paradigma | Motor | Lenguaje de consulta |
|---|---|---|
| Relacional | PostgreSQL | SQL |
| Documental | MongoDB | MQL |
| Grafo | Neo4j | Cypher |
| Warehouse en la nube | BigQuery | SQL |
| Lógico | Prolog | Cláusulas de Horn |

---

## Resultados de ingesta

Carga de aproximadamente 250,000 registros por motor:

| Motor | Tiempo | Relativo |
|---|---|---|
| MongoDB | 25.74 s | 1.00× |
| PostgreSQL | 37.26 s | 1.45× |
| BigQuery | 41.28 s | 1.60× |
| Neo4j | 88.26 s | 3.43× |

MongoDB gana por escribir documentos sin validación de integridad referencial. Neo4j paga el
costo de materializar relaciones como aristas de primera clase — la inversión que luego recupera
en las consultas de recorrido.

## Resultados de consultas

| Consulta | PostgreSQL | MongoDB | Neo4j | BigQuery |
|---|---|---|---|---|
| Q1 — COUNT por estado | **336 ms** | 1,418 ms | 1,622 ms | 5,507 ms |
| Q2 — Ingresos por estadio | **373 ms** | 2,605 ms | 2,582 ms | 5,478 ms |
| Q3 — JOIN ciudad-aficionado | **443 ms** | 704 ms | 645 ms | 4,731 ms |
| Q4 — Recorrido de 4 niveles | 5,183 ms | 4,817 ms | **3,004 ms** | 3,843 ms |
| Q5 — Top 10 aficionados | 2,178 ms | 1,403 ms | **863 ms** | 3,058 ms |

## Lo que muestran los datos

**PostgreSQL domina las agregaciones planas.** En Q1 es 16.4× más rápido que BigQuery y en Q2,
14.7×. Con este volumen de datos, el índice B-tree local le gana holgadamente al procesamiento
distribuido.

**Neo4j gana cuando la consulta atraviesa relaciones.** En el recorrido de cuatro niveles (Q4) es
1.7× más rápido que PostgreSQL, que necesita cuatro JOINs anidados. En Q5 la ventaja llega a 2.5×
sobre PostgreSQL.

**BigQuery es el más lento en todo.** Y ese es el hallazgo interesante: a esta escala su overhead
de coordinación no se amortiza. BigQuery está diseñado para terabytes, no para 250 mil registros.
El benchmark ilustra que elegir la herramienta "más potente" sin considerar el volumen es un error
de diseño.

---

## Dominio modelado

Sistema de boletaje con seis entidades: equipos, estadios, secciones, partidos, aficionados y boletos.

| Entidad | Registros |
|---|---|
| Aficionados | 50,000 |
| Partidos | 500 |
| Secciones | 120 |
| Equipos | 20 |
| Estadios | 20 |
| Boletos | ~200,000 |

---

## Estructura del repositorio

```
├── benchmark_futbol.ipynb           # Orquestador del benchmark
├── futbol_inserts.sql               # PostgreSQL: datos de prueba
├── futbol_bigquery_schema.sql       # BigQuery: esquema analítico
├── futbol_mongodb_schema.js         # MongoDB: colecciones y validadores
├── futbol_neo4j_schema.cypher       # Neo4j: nodos y relaciones
├── futbol_prolog.pl                 # Prolog: hechos y reglas
├── reporte_benchmark.txt            # Tiempos crudos
├── graficas/                        # Gráficas del benchmark y del dashboard
└── docs/
    ├── reporte_doc.pdf              # Reporte formal
    ├── reporte_pagina.html          # Reporte como página web
    ├── futbol_SQL_vs_Prolog.pdf     # Comparación de paradigmas
    └── instrucciones_instalacion.txt
```

Los esquemas se quedan en la raíz porque el notebook los lee desde la carpeta en la que se ejecuta.

---

## Reproducirlo

Necesitas los cuatro motores corriendo localmente (Neo4j y MongoDB se pueden levantar con Docker)
más credenciales de BigQuery. Las instrucciones detalladas están en
`docs/instrucciones_instalacion.txt`.

```bash
pip install -r requirements.txt
jupyter notebook benchmark_futbol.ipynb
```

**Sobre los resultados**: los tiempos se midieron en una sola máquina el 26 de mayo de 2026. Son
comparables entre sí porque comparten hardware y dataset, pero no son números absolutos — en otro
equipo cambiarán las magnitudes, aunque el patrón relativo debería sostenerse.

---

## Gráficas incluidas

En `graficas/`: `grafica_ingesta.png` · `grafica_consultas_agrupadas.png` · `grafica_consultas_detalle.png` ·
`grafica_heatmap.png` (rojo = lento, verde = rápido) · `grafica_radar.png` (perfil de rendimiento
por motor)

![Mapa de calor de tiempos por motor y consulta](graficas/grafica_heatmap.png)

---

Proyecto desarrollado para la asignatura de Bases de Datos No Estructuradas, Licenciatura en
Ciencia de Datos, UNAM FES Acatlán. Autor: Arturo Jaramillo Salmerón.
