BEGIN;

-- 1. Reordenar los 25 eventos existentes (usando negativos temporales para evitar choque con UNIQUE)
UPDATE eventos SET orden_cronologico = -1  WHERE orden_cronologico = 1;  -- Anunciación
UPDATE eventos SET orden_cronologico = -2  WHERE orden_cronologico = 2;  -- Nacimiento
UPDATE eventos SET orden_cronologico = -3  WHERE orden_cronologico = 3;  -- Presentación en el Templo
-- (#4 será Visita de Magos y Huida a Egipto)
UPDATE eventos SET orden_cronologico = -5  WHERE orden_cronologico = 4;  -- Niño Jesús en el Templo
UPDATE eventos SET orden_cronologico = -6  WHERE orden_cronologico = 5;  -- Bautismo en el Jordán
UPDATE eventos SET orden_cronologico = -7  WHERE orden_cronologico = 6;  -- Tentaciones en el Desierto
UPDATE eventos SET orden_cronologico = -8  WHERE orden_cronologico = 7;  -- Bodas de Caná
UPDATE eventos SET orden_cronologico = -9  WHERE orden_cronologico = 8;  -- Llamado Primeros Discípulos
-- (#10 será Elección de los Doce Apóstoles)
UPDATE eventos SET orden_cronologico = -11 WHERE orden_cronologico = 9;  -- Diálogo con Nicodemo
UPDATE eventos SET orden_cronologico = -12 WHERE orden_cronologico = 10; -- Mujer Samaritana
UPDATE eventos SET orden_cronologico = -13 WHERE orden_cronologico = 11; -- Sermón de la Montaña
UPDATE eventos SET orden_cronologico = -14 WHERE orden_cronologico = 12; -- Tempestad Calmada
UPDATE eventos SET orden_cronologico = -15 WHERE orden_cronologico = 13; -- Alimentación Cinco Mil
UPDATE eventos SET orden_cronologico = -16 WHERE orden_cronologico = 14; -- Curación del Paralítico
-- (#17 será Parábola del Buen Samaritano)
-- (#18 será Parábola del Hijo Pródigo)
UPDATE eventos SET orden_cronologico = -19 WHERE orden_cronologico = 15; -- Confesión de Pedro
UPDATE eventos SET orden_cronologico = -20 WHERE orden_cronologico = 16; -- Transfiguración
-- (#21 será Jesús Bendice a los Niños)
-- (#22 será Mujer sorprendida en adulterio)
-- (#23 será Curación del Ciego de Nacimiento)
-- (#24 será Encuentro con Zaqueo)
UPDATE eventos SET orden_cronologico = -25 WHERE orden_cronologico = 17; -- Resurrección de Lázaro
UPDATE eventos SET orden_cronologico = -26 WHERE orden_cronologico = 18; -- Entrada Triunfal en Jerusalén
UPDATE eventos SET orden_cronologico = -27 WHERE orden_cronologico = 19; -- Última Cena
UPDATE eventos SET orden_cronologico = -28 WHERE orden_cronologico = 20; -- Oración en Getsemaní
UPDATE eventos SET orden_cronologico = -29 WHERE orden_cronologico = 21; -- Juicio ante Sanedrín y Pilato
-- (#30 será Negación de Pedro)
UPDATE eventos SET orden_cronologico = -31 WHERE orden_cronologico = 22; -- Crucifixión y Muerte
UPDATE eventos SET orden_cronologico = -32 WHERE orden_cronologico = 23; -- Resurrección y Sepulcro Vacío
UPDATE eventos SET orden_cronologico = -33 WHERE orden_cronologico = 24; -- Discípulos de Emaús y Tomás
-- (#34 será Reconciliación con Pedro junto al Lago)
UPDATE eventos SET orden_cronologico = -35 WHERE orden_cronologico = 25; -- Gran Comisión y Ascensión

UPDATE eventos SET orden_cronologico = ABS(orden_cronologico) WHERE orden_cronologico < 0;

-- 2. Agregar nuevas ubicaciones relevantes
INSERT INTO ubicaciones (nombre_lugar, region, latitud, longitud) VALUES
('Belén / Camino a Egipto', 'Judea / Egipto', 31.7054, 35.2024),
('Monte de Galilea', 'Galilea', 32.8900, 35.5400),
('Camino de Jerusalén a Jericó', 'Judea', 31.8300, 35.3800),
('Perea (Al otro lado del Jordán)', 'Perea', 32.0500, 35.6500),
('Estanque de Siloé (Jerusalén)', 'Judea', 31.7706, 35.2350),
('Jericó', 'Judea', 31.8711, 35.4444),
('Patio del Sumo Sacerdote (Jerusalén)', 'Judea', 31.7740, 35.2290),
('Orillas del Mar de Tiberíades', 'Galilea', 32.8750, 35.5650);

-- 3. Insertar las 10 historias nuevas con enfoque claro para todo público
INSERT INTO eventos (orden_cronologico, titulo, etapa_ministerio, fecha_aproximada, tipo_evento, resumen_cristologico, ubicacion_id) VALUES
(4, 'La Visita de los Magos y la Huida a Egipto', 'Infancia', '4 a.C.', 'Encarnación', 'Sabios de otras naciones reconocen en Jesús al Rey esperado por toda la humanidad, mientras Él comparte desde niño el dolor de los perseguidos huyendo como refugiado a Egipto.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Belén / Camino a Egipto' LIMIT 1)),
(10, 'La Elección de los Doce Apóstoles', 'Primer Año (Inicio)', '27 d.C.', 'Vocación / Reino', 'Jesús forma su comunidad cercana eligiendo a doce personas comunes y muy distintas entre sí para enseñarles a vivir el amor de Dios y continuar su misión en el mundo.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Monte de Galilea' LIMIT 1)),
(17, 'La Parábola del Buen Samaritano', 'Segundo Año (Popularidad)', '28 d.C.', 'Enseñanza', 'A través de una historia sencilla, Jesús enseña que amar a Dios significa ayudar con compasión a cualquier persona necesitada, rompiendo prejuicios religiosos y sociales.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Camino de Jerusalén a Jericó' LIMIT 1)),
(18, 'La Parábola del Hijo Pródigo (El Padre Misericordioso)', 'Segundo Año (Popularidad)', '28 d.C.', 'Enseñanza', 'Jesús muestra el verdadero rostro de Dios: no es un juez severo, sino un Padre lleno de ternura que siempre espera, perdona y celebra el regreso de quien se había alejado.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Perea (Al otro lado del Jordán)' LIMIT 1)),
(21, 'Jesús Bendice a los Niños', 'Tercer Año (Oposición)', '29 d.C.', 'Enseñanza', 'En una época donde los niños no tenían voz ni derechos, Jesús los abraza, los bendice y enseña que para conocer a Dios hay que tener un corazón sencillo y confiado como el de ellos.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Perea (Al otro lado del Jordán)' LIMIT 1)),
(22, 'La Mujer Sorprendida en Adulterio ("El que esté sin pecado...")', 'Tercer Año (Oposición)', '29 d.C.', 'Misericordia', 'Frente a quienes querían apedrear a una mujer, Jesús desarma la hipocresía, defiende su dignidad humana sin condenarla y la invita a comenzar una vida nueva en libertad.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(23, 'La Curación del Ciego de Nacimiento', 'Tercer Año (Oposición)', '29 d.C.', 'Milagro', 'Jesús se presenta como "la Luz del mundo", devolviendo la vista a un hombre excluido desde su nacimiento y mostrando que la peor ceguera es negarse a ver el bien.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Estanque de Siloé (Jerusalén)' LIMIT 1)),
(24, 'El Encuentro con Zaqueo en Jericó', 'Tercer Año (Oposición)', '30 d.C.', 'Misericordia', 'Jesús se invita a comer a la casa de Zaqueo, un jefe de cobradores de impuestos odiado por todos; su cercanía sin juicios logra que Zaqueo cambie de vida y reparta sus bienes.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Jericó' LIMIT 1)),
(30, 'La Negación de Pedro y su Arrepentimiento', 'Semana Santa', '30 d.C.', 'Pasión', 'Un momento profundamente humano: vencido por el miedo tras el arresto de Jesús, Pedro niega conocerlo tres veces y llora amargamente al cruzar su mirada comprensiva.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Patio del Sumo Sacerdote (Jerusalén)' LIMIT 1)),
(34, 'La Reconciliación con Pedro ("¿Me amas?")', 'Resurrección y Gloria', '30 d.C.', 'Resurrección', 'Tras resucitar, Jesús prepara desayuno a sus amigos junto al lago y le pregunta tres veces a Pedro si lo ama, sanando su culpa por haberlo negado y confiándole su comunidad.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Orillas del Mar de Tiberíades' LIMIT 1));

-- 4. Insertar los pasajes paralelos de los 4 Evangelios para las 10 historias nuevas
INSERT INTO pasajes_biblicos (evento_id, evangelista, cita, texto_resumen) VALUES
-- #4 Magos y Huida a Egipto
((SELECT id FROM eventos WHERE orden_cronologico = 4), 'Mateo', 'Mt 2:1-18', 'Sabios de Oriente siguen una estrella para adorar al Niño con oro, incienso y mirra; José huye con María y Jesús a Egipto para salvarlo de Herodes.'),
-- #10 Elección de los Doce
((SELECT id FROM eventos WHERE orden_cronologico = 10), 'Mateo', 'Mt 10:1-4', 'Jesús reúne a sus doce discípulos y les da autoridad para sanar enfermedades y anunciar la cercanía del Reino.'),
((SELECT id FROM eventos WHERE orden_cronologico = 10), 'Marcos', 'Mc 3:13-19', 'Sube al monte y llama a doce para que estén con Él y enviarlos a predicar con amor y autoridad.'),
((SELECT id FROM eventos WHERE orden_cronologico = 10), 'Lucas', 'Lc 6:12-16', 'Tras pasar toda la noche en oración, elige a doce de sus discípulos y los llama apóstoles.'),
-- #17 Buen Samaritano
((SELECT id FROM eventos WHERE orden_cronologico = 17), 'Lucas', 'Lc 10:25-37', 'Un samaritano extranjero se detiene a curar y cuidar a un hombre herido en el camino, demostrando quién es verdadero prójimo.'),
-- #18 Hijo Pródigo
((SELECT id FROM eventos WHERE orden_cronologico = 18), 'Lucas', 'Lc 15:11-32', 'Un hijo malgasta su herencia y vuelve arrepentido; su padre corre a abrazarlo y organiza una fiesta porque había vuelto a la vida.'),
-- #21 Jesús bendice a los niños
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Mateo', 'Mt 19:13-15', 'Pide que dejen que los niños se acerquen a Él y les impone las manos para bendecirlos.'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Marcos', 'Mc 10:13-16', 'Se indigna cuando intentan apartar a los niños, los toma en sus brazos y los bendice con ternura.'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Lucas', 'Lc 18:15-17', 'Llama a los niños hacia sí y enseña que el Reino de Dios pertenece a quienes tienen un corazón como el suyo.'),
-- #22 Mujer sorprendida en adulterio
((SELECT id FROM eventos WHERE orden_cronologico = 22), 'Juan', 'Jn 8:1-11', 'Ante los acusadores dice: "El que esté sin pecado que tire la primera piedra"; luego le dice a ella: "Tampoco yo te condeno; vete y no peques más".'),
-- #23 Ciego de nacimiento
((SELECT id FROM eventos WHERE orden_cronologico = 23), 'Juan', 'Jn 9:1-41', 'Sana a un ciego de nacimiento en el estanque de Siloé, quien defiende con valentía a Jesús ante los líderes religiosos.'),
-- #24 Encuentro con Zaqueo
((SELECT id FROM eventos WHERE orden_cronologico = 24), 'Lucas', 'Lc 19:1-10', 'Zaqueo sube a un árbol para ver a Jesús; Jesús lo llama por su nombre, se hospeda en su casa y afirma que vino a buscar lo que estaba perdido.'),
-- #30 Negación de Pedro
((SELECT id FROM eventos WHERE orden_cronologico = 30), 'Mateo', 'Mt 26:69-75', 'En el patio del sumo sacerdote Pedro niega tres veces conocer a Jesús; al cantar el gallo sale fuera y llora amargamente.'),
((SELECT id FROM eventos WHERE orden_cronologico = 30), 'Marcos', 'Mc 14:66-72', 'Tras negar a Jesús por tercera vez, canta el gallo por segunda vez y Pedro rompe a llorar recordando sus palabras.'),
((SELECT id FROM eventos WHERE orden_cronologico = 30), 'Lucas', 'Lc 22:54-62', 'Al tercer rechazo, el Señor se vuelve y mira a Pedro con compasión; Pedro recuerda el anuncio y llora.'),
((SELECT id FROM eventos WHERE orden_cronologico = 30), 'Juan', 'Jn 18:15-27', 'Junto al fuego de brasas en el patio, Pedro niega ser discípulo de Jesús mientras lo interrogan dentro.'),
-- #34 Reconciliación con Pedro
((SELECT id FROM eventos WHERE orden_cronologico = 34), 'Juan', 'Jn 21:1-19', 'Tras una pesca milagrosa y compartir pan y pescado en la orilla, Jesús rehabilita a Pedro preguntándole tres veces: "Simón, ¿me amas?".');

-- 5. Agregar nuevos personajes y testigos
INSERT INTO personajes (nombre, rol_o_grupo) VALUES
('Sabios de Oriente (Magos)', 'Buscadores / Testigos'),
('Los Doce Apóstoles', 'Comunidad Apostólica'),
('Niños de Judea', 'Testigos / Bendecidos'),
('Ciego de Nacimiento', 'Beneficiario de milagro'),
('Zaqueo', 'Recaudador / Transformado');

-- 6. Vincular testigos con las historias nuevas
INSERT INTO evento_personaje (evento_id, personaje_id, tipo_participacion) VALUES
((SELECT id FROM eventos WHERE orden_cronologico = 4), (SELECT id FROM personajes WHERE nombre = 'Sabios de Oriente (Magos)' LIMIT 1), 'Adoradores'),
((SELECT id FROM eventos WHERE orden_cronologico = 4), (SELECT id FROM personajes WHERE nombre = 'María (Madre de Jesús)' LIMIT 1), 'Madre'),
((SELECT id FROM eventos WHERE orden_cronologico = 4), (SELECT id FROM personajes WHERE nombre = 'José de Nazaret' LIMIT 1), 'Protector'),
((SELECT id FROM eventos WHERE orden_cronologico = 10), (SELECT id FROM personajes WHERE nombre = 'Los Doce Apóstoles' LIMIT 1), 'Elegidos'),
((SELECT id FROM eventos WHERE orden_cronologico = 10), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Apóstol'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), (SELECT id FROM personajes WHERE nombre = 'Niños de Judea' LIMIT 1), 'Bendecidos'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), (SELECT id FROM personajes WHERE nombre = 'Los Doce Apóstoles' LIMIT 1), 'Testigos'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), (SELECT id FROM personajes WHERE nombre = 'Multitudes' LIMIT 1), 'Testigos'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), (SELECT id FROM personajes WHERE nombre = 'Ciego de Nacimiento' LIMIT 1), 'Sanado / Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 24), (SELECT id FROM personajes WHERE nombre = 'Zaqueo' LIMIT 1), 'Anfitrión / Transformado'),
((SELECT id FROM eventos WHERE orden_cronologico = 30), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Protagonista'),
((SELECT id FROM eventos WHERE orden_cronologico = 34), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Reconciliado'),
((SELECT id FROM eventos WHERE orden_cronologico = 34), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Testigo');

COMMIT;