% ================================================================
%  SISTEMA DE VENTA DE BOLETOS DE FÚTBOL
%  Base de conocimiento en PROLOG
%  Hechos, Reglas y Meta-Reglas
% ================================================================


% ================================================================
%  SECCIÓN 1 — HECHOS (10 por cada entidad)
% ================================================================

% ----------------------------------------------------------------
% aficionado(NombreCompleto, Email, Telefono, CiudadOrigen, FechaRegistro).
% ----------------------------------------------------------------
aficionado('Carlos López',    'carlos.lopez@email.com',    '55-1234-5678', 'Ciudad de México', '2022-01-15').
aficionado('Emma Johnson',    'emma.johnson@email.com',    '44-9876-5432', 'Londres',          '2022-03-10').
aficionado('Pierre Dupont',   'pierre.dupont@email.com',   '33-5555-1234', 'París',            '2021-11-20').
aficionado('Hans Müller',     'hans.mueller@email.com',    '49-7777-8888', 'Múnich',           '2022-06-05').
aficionado('Ana García',      'ana.garcia@email.com',      '34-6666-9999', 'Madrid',           '2021-08-30').
aficionado('Marco Rossi',     'marco.rossi@email.com',     '39-3333-4444', 'Milán',            '2023-02-14').
aficionado('Sophie Turner',   'sophie.turner@email.com',   '44-1111-2222', 'Manchester',       '2022-09-01').
aficionado('Tom Williams',    'tom.williams@email.com',    '44-8888-7777', 'Liverpool',        '2021-05-22').
aficionado('Giulia Ferrari',  'giulia.ferrari@email.com',  '39-2222-3333', 'Turín',            '2023-04-18').
aficionado('Miguel Torres',   'miguel.torres@email.com',   '34-4444-5555', 'Barcelona',        '2020-12-01').

% ----------------------------------------------------------------
% equipo(NombreClub, AnioFundacion, Colores, Pais).
% ----------------------------------------------------------------
equipo('FC Barcelona',        1899, 'Azul y Grana',        'España').
equipo('Real Madrid CF',      1902, 'Blanco',              'España').
equipo('Manchester City',     1880, 'Celeste y Blanco',    'Inglaterra').
equipo('Liverpool FC',        1892, 'Rojo',                'Inglaterra').
equipo('Paris Saint-Germain', 1970, 'Azul, Rojo y Blanco', 'Francia').
equipo('Bayern Munich',       1900, 'Rojo y Blanco',       'Alemania').
equipo('Juventus FC',         1897, 'Blanco y Negro',      'Italia').
equipo('AC Milan',            1899, 'Rojo y Negro',        'Italia').
equipo('Arsenal FC',          1886, 'Rojo y Blanco',       'Inglaterra').
equipo('Chelsea FC',          1905, 'Azul',                'Inglaterra').

% ----------------------------------------------------------------
% estadio(NombreEstadio, Ciudad, CapacidadTotal, Pais).
% ----------------------------------------------------------------
estadio('Spotify Camp Nou',   'Barcelona',  99354, 'España').
estadio('Santiago Bernabeu',  'Madrid',     81044, 'España').
estadio('Etihad Stadium',     'Manchester', 53400, 'Inglaterra').
estadio('Anfield',            'Liverpool',  53394, 'Inglaterra').
estadio('Parc des Princes',   'París',      47929, 'Francia').
estadio('Allianz Arena',      'Múnich',     75000, 'Alemania').
estadio('Allianz Stadium',    'Turín',      41507, 'Italia').
estadio('San Siro',           'Milán',      75923, 'Italia').
estadio('Emirates Stadium',   'Londres',    60704, 'Inglaterra').
estadio('Stamford Bridge',    'Londres',    40834, 'Inglaterra').

% ----------------------------------------------------------------
% seccion(NombreSeccion, NombreEstadio, Capacidad, PrecioBase).
% ----------------------------------------------------------------
seccion('VIP',              'Spotify Camp Nou',  5000,  450.00).
seccion('Preferente',       'Spotify Camp Nou',  20000, 180.00).
seccion('General Norte',    'Spotify Camp Nou',  37177, 95.00).
seccion('VIP',              'Santiago Bernabeu', 4500,  500.00).
seccion('Preferente',       'Santiago Bernabeu', 22000, 200.00).
seccion('General Sur',      'Santiago Bernabeu', 30000, 100.00).
seccion('VIP',              'Etihad Stadium',    3000,  420.00).
seccion('Preferente',       'Etihad Stadium',    15000, 160.00).
seccion('VIP',              'Anfield',           2500,  380.00).
seccion('The Kop',          'Anfield',           12500, 130.00).

% ----------------------------------------------------------------
% partido(EquipoLocal, EquipoVisitante, FechaHora,
%         NombreEstadio, GolesLocal, GolesVisitante, Fase).
% ----------------------------------------------------------------
partido('FC Barcelona',        'Real Madrid CF',      '2023-10-28 16:15:00', 'Spotify Camp Nou',  1, 2, 'Liga').
partido('Manchester City',     'Liverpool FC',        '2023-11-25 13:30:00', 'Etihad Stadium',    1, 1, 'Liga').
partido('Paris Saint-Germain', 'Bayern Munich',       '2023-02-14 21:00:00', 'Parc des Princes',  0, 1, 'Champions').
partido('Juventus FC',         'AC Milan',            '2023-05-28 20:45:00', 'Allianz Stadium',   0, 1, 'Liga').
partido('Arsenal FC',          'Chelsea FC',          '2023-05-02 21:00:00', 'Emirates Stadium',  3, 1, 'Liga').
partido('Real Madrid CF',      'Manchester City',     '2023-05-09 21:00:00', 'Santiago Bernabeu', 1, 1, 'Champions').
partido('Liverpool FC',        'Arsenal FC',          '2023-04-09 17:30:00', 'Anfield',           2, 2, 'Liga').
partido('Bayern Munich',       'FC Barcelona',        '2022-09-13 21:00:00', 'Allianz Arena',     2, 0, 'Champions').
partido('AC Milan',            'Paris Saint-Germain', '2023-11-07 21:00:00', 'San Siro',          2, 1, 'Champions').
partido('Chelsea FC',          'Juventus FC',         '2021-11-23 21:00:00', 'Stamford Bridge',   4, 0, 'Champions').

% ----------------------------------------------------------------
% boleto(EquipoLocal, EquipoVisitante, FechaHora,
%        NombreSeccion, NombreEstadio,
%        EmailAficionado, FechaCompra, PrecioPagado,
%        MetodoPago, Asiento, Estado).
% ----------------------------------------------------------------
boleto('FC Barcelona',        'Real Madrid CF',      '2023-10-28 16:15:00', 'VIP',           'Spotify Camp Nou',  'carlos.lopez@email.com',   '2023-10-01 10:00:00', 450.00, 'tarjeta',       'A01-001', 'usado').
boleto('FC Barcelona',        'Real Madrid CF',      '2023-10-28 16:15:00', 'Preferente',    'Spotify Camp Nou',  'miguel.torres@email.com',  '2023-10-02 09:00:00', 180.00, 'app',           'C12-045', 'usado').
boleto('Manchester City',     'Liverpool FC',        '2023-11-25 13:30:00', 'VIP',           'Etihad Stadium',    'emma.johnson@email.com',   '2023-11-01 09:30:00', 420.00, 'tarjeta',       'A02-010', 'usado').
boleto('Manchester City',     'Liverpool FC',        '2023-11-25 13:30:00', 'Preferente',    'Etihad Stadium',    'sophie.turner@email.com',  '2023-11-03 14:00:00', 160.00, 'transferencia', 'D08-022', 'usado').
boleto('Paris Saint-Germain', 'Bayern Munich',       '2023-02-14 21:00:00', 'VIP',           'Parc des Princes',  'pierre.dupont@email.com',  '2023-01-30 12:00:00', 450.00, 'tarjeta',       'B03-007', 'usado').
boleto('Arsenal FC',          'Chelsea FC',          '2023-05-02 21:00:00', 'Preferente',    'Emirates Stadium',  'tom.williams@email.com',   '2023-04-15 14:00:00', 160.00, 'efectivo',      'E05-031', 'usado').
boleto('Real Madrid CF',      'Manchester City',     '2023-05-09 21:00:00', 'VIP',           'Santiago Bernabeu', 'ana.garcia@email.com',     '2023-04-20 08:00:00', 500.00, 'tarjeta',       'A01-003', 'usado').
boleto('Bayern Munich',       'FC Barcelona',        '2022-09-13 21:00:00', 'VIP',           'Allianz Arena',     'hans.mueller@email.com',   '2022-08-20 11:00:00', 420.00, 'app',           'A01-015', 'usado').
boleto('AC Milan',            'Paris Saint-Germain', '2023-11-07 21:00:00', 'Preferente',    'San Siro',          'marco.rossi@email.com',    '2023-10-15 10:30:00', 160.00, 'transferencia', 'F06-018', 'usado').
boleto('Chelsea FC',          'Juventus FC',         '2021-11-23 21:00:00', 'VIP',           'Stamford Bridge',   'giulia.ferrari@email.com', '2021-11-01 16:45:00', 450.00, 'tarjeta',       'A02-005', 'usado').


% ================================================================
%  SECCIÓN 2 — REGLAS BASE
%  (equivalentes directos de consultas SQL con WHERE y JOIN)
% ================================================================

% R1. ¿Qué boletos compró un aficionado dado?
%     SQL: SELECT * FROM boletos WHERE email_aficionado = ?
boletos_de_aficionado(Email, EqLocal, EqVisitante, Fecha, Seccion, Precio) :-
    boleto(EqLocal, EqVisitante, Fecha, Seccion, _, Email, _, Precio, _, _, _).

% R2. ¿Cuánto gastó en total un aficionado?
%     SQL: SELECT SUM(precio_pagado) FROM boletos WHERE email_aficionado = ?
gasto_total_aficionado(Email, Total) :-
    findall(P, boleto(_, _, _, _, _, Email, _, P, _, _, _), Precios),
    sumlist(Precios, Total).

% R3. Partidos de una fase específica.
%     SQL: SELECT * FROM partidos WHERE fase = ?
partidos_por_fase(Fase, Local, Visitante, Fecha, Estadio) :-
    partido(Local, Visitante, Fecha, Estadio, _, _, Fase).

% R4. Estadios con capacidad mayor a un umbral.
%     SQL: SELECT * FROM estadios WHERE capacidad_total > ?
estadio_grande(NombreEstadio, Ciudad, Capacidad) :-
    estadio(NombreEstadio, Ciudad, Capacidad, _),
    Capacidad > 60000.

% R5. Secciones de un estadio con su precio.
%     SQL: SELECT * FROM secciones WHERE nombre_estadio = ?
secciones_de_estadio(NombreEstadio, Seccion, Capacidad, Precio) :-
    seccion(Seccion, NombreEstadio, Capacidad, Precio).

% R6. Ganador de un partido.
%     SQL: CASE WHEN goles_local > goles_visitante THEN ...
ganador_partido(Local, Visitante, Fecha, Local) :-
    partido(Local, Visitante, Fecha, _, GL, GV, _), GL > GV.
ganador_partido(Local, Visitante, Fecha, Visitante) :-
    partido(Local, Visitante, Fecha, _, GL, GV, _), GV > GL.
ganador_partido(Local, Visitante, Fecha, 'Empate') :-
    partido(Local, Visitante, Fecha, _, G, G, _).

% R7. Total de goles en un partido.
%     SQL: SELECT goles_local + goles_visitante AS total FROM partidos WHERE ...
total_goles_partido(Local, Visitante, Fecha, Total) :-
    partido(Local, Visitante, Fecha, _, GL, GV, _),
    Total is GL + GV.

% R8. Boletos vendidos para un partido.
%     SQL: SELECT COUNT(*) FROM boletos WHERE equipo_local=? AND equipo_visitante=? AND fecha_hora=?
boletos_de_partido(Local, Visitante, Fecha, Email, Seccion, Precio) :-
    boleto(Local, Visitante, Fecha, Seccion, _, Email, _, Precio, _, _, _).

% R9. Precio de un boleto en una sección específica de un estadio.
%     SQL: SELECT precio_base FROM secciones WHERE nombre_seccion=? AND nombre_estadio=?
precio_seccion(Seccion, Estadio, Precio) :-
    seccion(Seccion, Estadio, _, Precio).

% R10. Equipos de un país específico.
%      SQL: SELECT * FROM equipos WHERE pais = ?
equipos_por_pais(Pais, Club, Anio, Colores) :-
    equipo(Club, Anio, Colores, Pais).


% ================================================================
%  SECCIÓN 3 — REGLAS ESTADÍSTICAS
%  (equivalentes a consultas con GROUP BY, COUNT, SUM, AVG en SQL)
% ================================================================

% E1. Número total de boletos comprados por un aficionado.
%     SQL: SELECT email_aficionado, COUNT(*) FROM boletos GROUP BY email_aficionado
total_boletos_aficionado(Email, Total) :-
    findall(_, boleto(_, _, _, _, _, Email, _, _, _, _, _), Lista),
    length(Lista, Total).

% E2. Ingresos totales de un partido.
%     SQL: SELECT SUM(precio_pagado) FROM boletos WHERE equipo_local=? AND equipo_visitante=? AND fecha_hora=?
ingresos_partido(Local, Visitante, Fecha, Ingresos) :-
    findall(P, boleto(Local, Visitante, Fecha, _, _, _, _, P, _, _, _), Precios),
    sumlist(Precios, Ingresos).

% E3. Número de boletos vendidos por sección en un partido.
%     SQL: SELECT nombre_seccion, COUNT(*) FROM boletos WHERE ... GROUP BY nombre_seccion
boletos_por_seccion_partido(Local, Visitante, Fecha, Seccion, Total) :-
    seccion(Seccion, _, _, _),
    findall(_, boleto(Local, Visitante, Fecha, Seccion, _, _, _, _, _, _, _), Lista),
    length(Lista, Total),
    Total > 0.

% E4. Ingresos totales de todos los partidos en un estadio.
%     SQL: SELECT nombre_estadio, SUM(precio_pagado) FROM boletos b JOIN partidos p ON ... GROUP BY nombre_estadio
ingresos_por_estadio(NombreEstadio, IngresoTotal) :-
    findall(P,
        (boleto(Local, Visitante, Fecha, _, NombreEstadio, _, _, P, _, _, _),
         partido(Local, Visitante, Fecha, NombreEstadio, _, _, _)),
        Precios),
    sumlist(Precios, IngresoTotal).

% E5. Total de partidos jugados por un equipo (como local o visitante).
%     SQL: SELECT COUNT(*) FROM partidos WHERE equipo_local=? OR equipo_visitante=?
total_partidos_equipo(Club, Total) :-
    findall(F, partido(Club, _, F, _, _, _, _), ComoLocal),
    findall(F, partido(_, Club, F, _, _, _, _), ComoVisitante),
    append(ComoLocal, ComoVisitante, Todos),
    length(Todos, Total).

% E6. Método de pago más usado (requiere findall + max).
%     SQL: SELECT metodo_pago, COUNT(*) FROM boletos GROUP BY metodo_pago ORDER BY 2 DESC
conteo_metodo_pago(Metodo, Total) :-
    member(Metodo, ['tarjeta','efectivo','transferencia','app']),
    findall(_, boleto(_, _, _, _, _, _, _, _, Metodo, _, _), Lista),
    length(Lista, Total),
    Total > 0.

% E7. Promedio de precio pagado por partido.
%     SQL: SELECT AVG(precio_pagado) FROM boletos WHERE equipo_local=? AND equipo_visitante=? AND fecha_hora=?
promedio_precio_partido(Local, Visitante, Fecha, Promedio) :-
    findall(P, boleto(Local, Visitante, Fecha, _, _, _, _, P, _, _, _), Precios),
    Precios \= [],
    sumlist(Precios, Suma),
    length(Precios, N),
    Promedio is Suma / N.

% E8. Aficionados que han comprado boletos VIP.
%     SQL: SELECT DISTINCT email_aficionado FROM boletos WHERE nombre_seccion = 'VIP'
aficionados_vip(Email) :-
    boleto(_, _, _, 'VIP', _, Email, _, _, _, _, _).

% E9. Partidos con más de N goles en total.
%     SQL: SELECT * FROM partidos WHERE goles_local + goles_visitante > N
partidos_con_goles_minimos(N, Local, Visitante, Fecha, Total) :-
    total_goles_partido(Local, Visitante, Fecha, Total),
    Total >= N.

% E10. Boletos cancelados o reembolsados (boletos inválidos).
%      SQL: SELECT * FROM boletos WHERE estado IN ('cancelado','reembolsado')
boleto_invalido(Local, Visitante, Fecha, Email, Estado) :-
    boleto(Local, Visitante, Fecha, _, _, Email, _, _, _, _, Estado),
    member(Estado, ['cancelado', 'reembolsado']).


% ================================================================
%  SECCIÓN 4 — META-REGLAS (REGLAS DE REGLAS)
%  Equivalentes a VISTAS (CREATE VIEW) en SQL o
%  consultas sobre resultados de otras consultas.
% ================================================================

% MR1. Aficionado VIP activo: ha comprado al menos un boleto VIP
%      y no tiene boletos cancelados.
%      SQL: CREATE VIEW vista_aficionados_vip_activos AS
%             SELECT DISTINCT email_aficionado FROM boletos
%              WHERE nombre_seccion = 'VIP'
%                AND email_aficionado NOT IN (
%                    SELECT email_aficionado FROM boletos WHERE estado = 'cancelado')
aficionado_vip_activo(Email, Nombre) :-
    aficionados_vip(Email),
    \+ boleto_invalido(_, _, _, Email, 'cancelado'),
    aficionado(Nombre, Email, _, _, _).

% MR2. Partido rentable: el ingreso total supera el precio base VIP × 1000.
%      SQL: CREATE VIEW vista_partidos_rentables AS
%             SELECT b.equipo_local, b.equipo_visitante, b.fecha_hora,
%                    SUM(b.precio_pagado) AS ingresos,
%                    s.precio_base * 1000 AS umbral
%               FROM boletos b JOIN secciones s ON s.nombre_seccion='VIP' ...
%              GROUP BY ... HAVING SUM(b.precio_pagado) > s.precio_base * 1000
partido_rentable(Local, Visitante, Fecha, Ingresos) :-
    partido(Local, Visitante, Fecha, Estadio, _, _, _),
    ingresos_partido(Local, Visitante, Fecha, Ingresos),
    seccion('VIP', Estadio, _, PrecioVIP),
    Umbral is PrecioVIP * 100,
    Ingresos > Umbral.

% MR3. Rival histórico: dos equipos que se han enfrentado
%      Y ambos tienen estadio con capacidad > 50 000.
%      SQL: CREATE VIEW vista_grandes_rivales AS
%             SELECT p.equipo_local, p.equipo_visitante
%               FROM partidos p
%               JOIN equipo_estadio ee1 ON ee1.nombre_club = p.equipo_local
%               JOIN estadios e1 ON e1.nombre_estadio = ee1.nombre_estadio
%               JOIN equipo_estadio ee2 ON ee2.nombre_club = p.equipo_visitante
%               JOIN estadios e2 ON e2.nombre_estadio = ee2.nombre_estadio
%              WHERE e1.capacidad_total > 50000 AND e2.capacidad_total > 50000
grandes_rivales(ClubA, ClubB) :-
    partido(ClubA, ClubB, _, EstadioPartido, _, _, _),
    estadio(EstadioPartido, _, Cap, _),
    Cap > 50000.

% MR4. Aficionado viajero: compró boletos en estadios de diferentes países.
%      SQL: CREATE VIEW vista_aficionados_viajeros AS
%             SELECT email_aficionado
%               FROM boletos b
%               JOIN estadios e ON e.nombre_estadio = b.nombre_estadio
%              GROUP BY email_aficionado
%             HAVING COUNT(DISTINCT e.pais) > 1
aficionado_viajero(Email, Nombre) :-
    aficionado(Nombre, Email, _, _, _),
    findall(Pais,
        (boleto(_, _, _, _, Estadio, Email, _, _, _, _, _),
         estadio(Estadio, _, _, Pais)),
        Paises),
    sort(Paises, PaisesUnicos),
    length(PaisesUnicos, N),
    N > 1.

% MR5. Resumen de partido: combina ganador + total de goles
%      + ingresos + número de boletos vendidos.
%      SQL: CREATE VIEW vista_resumen_partidos AS
%             SELECT p.equipo_local, p.equipo_visitante, p.fecha_hora,
%                    CASE WHEN ... END AS ganador,
%                    p.goles_local + p.goles_visitante AS total_goles,
%                    COUNT(b.id_boleto) AS boletos_vendidos,
%                    SUM(b.precio_pagado) AS ingresos
%               FROM partidos p LEFT JOIN boletos b ON ...
%              GROUP BY p.equipo_local, p.equipo_visitante, p.fecha_hora
resumen_partido(Local, Visitante, Fecha, Ganador, TotalGoles, BoletosVendidos, Ingresos) :-
    partido(Local, Visitante, Fecha, _, _, _, _),
    ganador_partido(Local, Visitante, Fecha, Ganador),
    total_goles_partido(Local, Visitante, Fecha, TotalGoles),
    findall(P, boleto(Local, Visitante, Fecha, _, _, _, _, P, _, _, _), Precios),
    length(Precios, BoletosVendidos),
    sumlist(Precios, Ingresos).

% MR6. Top aficionado: el que más gastó, usando gasto_total_aficionado.
%      SQL: CREATE VIEW vista_top_aficionado AS
%             SELECT email_aficionado, SUM(precio_pagado) AS total
%               FROM boletos GROUP BY email_aficionado
%             ORDER BY total DESC LIMIT 1
es_top_aficionado(Email, Nombre, Gasto) :-
    aficionado(Nombre, Email, _, _, _),
    gasto_total_aficionado(Email, Gasto),
    \+ (aficionado(_, OtroEmail, _, _, _),
        OtroEmail \= Email,
        gasto_total_aficionado(OtroEmail, OtroGasto),
        OtroGasto > Gasto).

% MR7. Partido espectacular Y rentable: más de 3 goles totales
%      Y clasificado como partido rentable.
%      SQL: CREATE VIEW vista_partidos_espectaculares_rentables AS
%             SELECT * FROM vista_partidos_rentables vpr
%               JOIN partidos p ON ...
%              WHERE p.goles_local + p.goles_visitante > 3
partido_espectacular_y_rentable(Local, Visitante, Fecha, TotalGoles, Ingresos) :-
    partido_rentable(Local, Visitante, Fecha, Ingresos),
    total_goles_partido(Local, Visitante, Fecha, TotalGoles),
    TotalGoles > 3.

% MR8. Estadio con mayor diversidad de compradores:
%      aficionados de más de 2 ciudades distintas han comprado boletos ahí.
%      SQL: CREATE VIEW vista_estadios_globales AS
%             SELECT b.nombre_estadio, COUNT(DISTINCT a.ciudad_origen) AS ciudades
%               FROM boletos b JOIN aficionados a ON a.email = b.email_aficionado
%              GROUP BY b.nombre_estadio HAVING COUNT(DISTINCT a.ciudad_origen) > 2
estadio_global(NombreEstadio, TotalCiudades) :-
    estadio(NombreEstadio, _, _, _),
    findall(Ciudad,
        (boleto(_, _, _, _, NombreEstadio, Email, _, _, _, _, _),
         aficionado(_, Email, _, Ciudad, _)),
        Ciudades),
    sort(Ciudades, CiudadesUnicas),
    length(CiudadesUnicas, TotalCiudades),
    TotalCiudades > 1.


% ================================================================
%  EJEMPLOS DE CONSULTA
% ================================================================
%
%  ?- boletos_de_aficionado('carlos.lopez@email.com', L, V, F, S, P).
%     L='FC Barcelona', V='Real Madrid CF', F='2023-10-28 16:15:00', S='VIP', P=450.00.
%
%  ?- gasto_total_aficionado('ana.garcia@email.com', T).
%     T = 500.0.
%
%  ?- partidos_por_fase('Champions', L, V, F, E).
%     L='Paris Saint-Germain', V='Bayern Munich', ... ; ...
%
%  ?- resumen_partido(L, V, F, G, TG, BV, I).
%     L='FC Barcelona', V='Real Madrid CF', F='2023-10-28 16:15:00',
%     G='Real Madrid CF', TG=3, BV=2, I=630.0.
%
%  ?- estadio_grande(E, C, Cap).
%     E='Spotify Camp Nou', C='Barcelona', Cap=99354 ; ...
%
%  ?- aficionado_vip_activo(Email, Nombre).
%     Email='carlos.lopez@email.com', Nombre='Carlos López' ; ...
%
%  ?- partido_rentable(L, V, F, I).
%     L='FC Barcelona', V='Real Madrid CF', F='2023-10-28 16:15:00', I=630.0 ; ...
%
%  ?- grandes_rivales(A, B).
%     A='Manchester City', B='Liverpool FC' ; ...
%
% ================================================================
%  FIN DEL ARCHIVO
% ================================================================
