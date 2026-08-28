// ================================================================
//  MONGODB — ESQUEMA Y CREACIÓN DE COLECCIONES
//  Sistema de Venta de Boletos de Fútbol
//  Versión: MongoDB 6.x / 7.x
// ================================================================
//
//  CÓMO EJECUTAR ESTE ARCHIVO:
//    mongosh futbol_tickets < futbol_mongodb_schema.js
//  O dentro de mongosh:
//    use futbol_tickets
//    load("futbol_mongodb_schema.js")
// ================================================================

use("futbol_tickets");

// ================================================================
//  DROP (limpieza para re-ejecución en desarrollo)
// ================================================================
db.boletos.drop();
db.aficionados.drop();
db.equipos.drop();
db.estadios.drop();
db.secciones.drop();
db.partidos.drop();

// ================================================================
//  1. COLECCIÓN: boletos
//  Documento principal — 6 niveles de anidamiento
//  Es la colección transaccional equivalente a la tabla boletos SQL
// ================================================================
db.createCollection("boletos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Boleto",
      required: ["fecha_compra", "precio_pagado", "metodo_pago",
                 "estado", "aficionado", "partido"],
      properties: {

        // ── Nivel 1: Boleto ──────────────────────────────────
        fecha_compra: {
          bsonType: "string",
          description: "Fecha y hora de compra del boleto (YYYY-MM-DD HH:MM:SS)"
        },
        precio_pagado: {
          bsonType: "double",
          minimum: 0,
          description: "Precio efectivamente pagado"
        },
        metodo_pago: {
          bsonType: "string",
          enum: ["tarjeta", "efectivo", "transferencia", "app"],
          description: "Método de pago utilizado"
        },
        estado: {
          bsonType: "string",
          enum: ["válido", "usado", "cancelado", "reembolsado"],
          description: "Estado actual del boleto"
        },

        // ── Nivel 2: Aficionado embebido ─────────────────────
        aficionado: {
          bsonType: "object",
          required: ["email", "nombre_completo"],
          properties: {
            nombre_completo: { bsonType: "string" },
            email:           { bsonType: "string" },
            telefono:        { bsonType: ["string", "null"] },
            ciudad_origen:   { bsonType: "string" },
            fecha_registro:  { bsonType: "string" }
          }
        },

        // ── Nivel 3: Partido embebido ─────────────────────────
        partido: {
          bsonType: "object",
          required: ["fecha_hora", "fase", "equipo_local",
                     "equipo_visitante", "estadio"],
          properties: {
            fecha_hora: { bsonType: "string" },
            fase: {
              bsonType: "string",
              enum: ["Liga", "Champions", "Copa", "Supercopa"]
            },
            resultado: {
              bsonType: "object",
              properties: {
                goles_local:     { bsonType: "int" },
                goles_visitante: { bsonType: "int" }
              }
            },

            // ── Nivel 4a: Equipo Local ──────────────────────
            equipo_local: {
              bsonType: "object",
              required: ["nombre_club"],
              properties: {
                nombre_club:    { bsonType: "string" },
                anio_fundacion: { bsonType: "int" },
                colores:        { bsonType: "string" },
                pais:           { bsonType: "string" }
              }
            },

            // ── Nivel 4b: Equipo Visitante ──────────────────
            equipo_visitante: {
              bsonType: "object",
              required: ["nombre_club"],
              properties: {
                nombre_club:    { bsonType: "string" },
                anio_fundacion: { bsonType: "int" },
                colores:        { bsonType: "string" },
                pais:           { bsonType: "string" }
              }
            },

            // ── Nivel 4c: Estadio ───────────────────────────
            estadio: {
              bsonType: "object",
              required: ["nombre_estadio"],
              properties: {
                nombre_estadio:  { bsonType: "string" },
                ciudad:          { bsonType: "string" },
                capacidad_total: { bsonType: "int" },
                pais:            { bsonType: "string" },

                // ── Nivel 5: Sección ────────────────────────
                seccion: {
                  bsonType: "object",
                  required: ["nombre_seccion"],
                  properties: {
                    nombre_seccion: { bsonType: "string" },
                    precio_base:    { bsonType: "double" },

                    // ── Nivel 6: Asiento ───────────────────
                    asiento: {
                      bsonType: "object",
                      properties: {
                        codigo: { bsonType: "string" },
                        fila:   { bsonType: "string" },
                        numero: { bsonType: "string" }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  },
  validationLevel:  "moderate",
  validationAction: "warn"
});

// ================================================================
//  2. COLECCIONES CATÁLOGO (documentos planos de referencia)
// ================================================================

db.createCollection("aficionados", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["email", "nombre_completo"],
      properties: {
        nombre_completo: { bsonType: "string" },
        email:           { bsonType: "string" },
        telefono:        { bsonType: ["string","null"] },
        ciudad_origen:   { bsonType: "string" },
        fecha_registro:  { bsonType: "string" }
      }
    }
  }
});

db.createCollection("equipos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["nombre_club", "pais"],
      properties: {
        nombre_club:    { bsonType: "string" },
        anio_fundacion: { bsonType: "int" },
        colores:        { bsonType: "string" },
        pais:           { bsonType: "string" }
      }
    }
  }
});

db.createCollection("estadios", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["nombre_estadio", "ciudad"],
      properties: {
        nombre_estadio:  { bsonType: "string" },
        ciudad:          { bsonType: "string" },
        capacidad_total: { bsonType: "int" },
        pais:            { bsonType: "string" }
      }
    }
  }
});

db.createCollection("secciones", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["nombre_seccion", "nombre_estadio"],
      properties: {
        nombre_seccion: { bsonType: "string" },
        nombre_estadio: { bsonType: "string" },
        capacidad:      { bsonType: "int" },
        precio_base:    { bsonType: "double" }
      }
    }
  }
});

db.createCollection("partidos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["equipo_local", "equipo_visitante", "fecha_hora"],
      properties: {
        equipo_local:     { bsonType: "string" },
        equipo_visitante: { bsonType: "string" },
        fecha_hora:       { bsonType: "string" },
        nombre_estadio:   { bsonType: "string" },
        goles_local:      { bsonType: ["int","null"] },
        goles_visitante:  { bsonType: ["int","null"] },
        fase: {
          bsonType: "string",
          enum: ["Liga","Champions","Copa","Supercopa"]
        }
      }
    }
  }
});

// ================================================================
//  ÍNDICES — equivalentes a los índices SQL
// ================================================================

// boletos: búsquedas frecuentes
db.boletos.createIndex({ "aficionado.email": 1 });
db.boletos.createIndex({ "partido.fecha_hora": 1 });
db.boletos.createIndex({ "partido.equipo_local.nombre_club": 1,
                          "partido.equipo_visitante.nombre_club": 1 });
db.boletos.createIndex({ "partido.estadio.nombre_estadio": 1 });
db.boletos.createIndex({ "estado": 1 });
db.boletos.createIndex({ "fecha_compra": 1 });
db.boletos.createIndex({ "partido.fase": 1 });

// compuesto para dashboards (agregar por mes y estadio)
db.boletos.createIndex({ "partido.estadio.nombre_estadio": 1,
                          "fecha_compra": 1,
                          "precio_pagado": 1 });

// catálogos
db.aficionados.createIndex({ "email": 1 }, { unique: true });
db.equipos.createIndex(    { "nombre_club": 1 }, { unique: true });
db.estadios.createIndex(   { "nombre_estadio": 1 }, { unique: true });
db.partidos.createIndex(   { "equipo_local": 1,
                              "equipo_visitante": 1,
                              "fecha_hora": 1 }, { unique: true });

// ================================================================
//  CÓMO CARGAR LOS DATOS (futbol_mongodb.json)
// ================================================================
//
//  Desde terminal (mongoimport):
//    mongoimport \
//      --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection boletos \
//      --file futbol_mongodb.json \
//      --jsonArray
//
//  Para las colecciones catálogo (usar archivos bq_*.ndjson):
//    mongoimport --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection aficionados --file bq_aficionados.ndjson
//    mongoimport --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection equipos     --file bq_equipos.ndjson
//    mongoimport --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection estadios    --file bq_estadios.ndjson
//    mongoimport --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection secciones   --file bq_secciones.ndjson
//    mongoimport --uri "mongodb://localhost:27017/futbol_tickets" \
//      --collection partidos    --file bq_partidos.ndjson
//
// ================================================================
//  CONSULTAS DE EJEMPLO
// ================================================================

// Q1. Boletos de un aficionado específico
db.boletos.find({ "aficionado.email": "carlos.lopez@email.com" }).pretty();

// Q2. Ingresos totales por estadio
db.boletos.aggregate([
  { $group: {
      _id: "$partido.estadio.nombre_estadio",
      ingresos_total: { $sum: "$precio_pagado" },
      boletos_vendidos: { $sum: 1 }
  }},
  { $sort: { ingresos_total: -1 } }
]);

// Q3. Boletos vendidos por mes (últimos 12 meses)
db.boletos.aggregate([
  { $addFields: {
      anio_mes: { $substr: ["$fecha_compra", 0, 7] }
  }},
  { $group: {
      _id: "$anio_mes",
      total_boletos: { $sum: 1 },
      ingresos: { $sum: "$precio_pagado" }
  }},
  { $sort: { _id: 1 } }
]);

// Q4. Top 10 aficionados por gasto total
db.boletos.aggregate([
  { $group: {
      _id: "$aficionado.email",
      nombre: { $first: "$aficionado.nombre_completo" },
      gasto_total: { $sum: "$precio_pagado" },
      boletos: { $sum: 1 }
  }},
  { $sort: { gasto_total: -1 } },
  { $limit: 10 }
]);

// Q5. Ingresos por fase de competición
db.boletos.aggregate([
  { $group: {
      _id: "$partido.fase",
      ingresos: { $sum: "$precio_pagado" },
      partidos: { $addToSet: "$partido.fecha_hora" }
  }},
  { $project: {
      ingresos: 1,
      num_partidos: { $size: "$partidos" }
  }},
  { $sort: { ingresos: -1 } }
]);

print("Esquema MongoDB creado correctamente.");
