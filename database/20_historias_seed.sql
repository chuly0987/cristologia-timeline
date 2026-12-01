BEGIN;

-- 1. Reordenar cronológicamente los 5 eventos existentes para intercalar los 20 nuevos
-- Usamos números negativos temporalmente para evitar conflicto con la restricción UNIQUE de orden_cronologico
UPDATE eventos SET orden_cronologico = -2  WHERE titulo = 'Nacimiento de Jesús';
UPDATE eventos SET orden_cronologico = -5  WHERE titulo = 'Bautismo de Jesús en el Jordán';
UPDATE eventos SET orden_cronologico = -7  WHERE titulo = 'Las Bodas de Caná';
UPDATE eventos SET orden_cronologico = -13 WHERE titulo = 'Alimentación de los Cinco Mil';
UPDATE eventos SET orden_cronologico = -19 WHERE titulo = 'La Última Cena e Institución de la Eucaristía';

UPDATE eventos SET orden_cronologico = ABS(orden_cronologico) WHERE orden_cronologico < 0;

-- 2. Insertar las nuevas ubicaciones geográficas de Tierra Santa
INSERT INTO ubicaciones (nombre_lugar, region, latitud, longitud) VALUES
('Nazaret', 'Galilea', 32.7019, 35.3035),
('Templo de Jerusalén', 'Judea', 31.7781, 35.2354),
('Desierto de Judea', 'Judea', 31.8333, 35.3667),
('Mar de Galilea / Cafarnaúm', 'Galilea', 32.8803, 35.5753),
('Sicar (Pozo de Jacob)', 'Samaria', 32.2134, 35.2852),
('Monte de las Bienaventuranzas', 'Galilea', 32.8808, 35.5558),
('Cesarea de Filipo', 'Iturea / Norte', 33.2481, 35.6939),
('Monte Tabor', 'Galilea', 32.6872, 35.3903),
('Betania', 'Judea', 31.7714, 35.2614),
('Getsemaní (Monte de los Olivos)', 'Judea', 31.7794, 35.2397),
('Gólgota / Calvario (Jerusalén)', 'Judea', 31.7785, 35.2296),
('Camino a Emaús / Cenáculo', 'Judea', 31.8000, 35.1500);

-- 3. Insertar las 20 historias nuevas en orden cronológico exacto (del #1 al #25)
INSERT INTO eventos (orden_cronologico, titulo, etapa_ministerio, fecha_aproximada, tipo_evento, resumen_cristologico, ubicacion_id) VALUES
(1, 'La Anunciación a María', 'Infancia', '5 a.C.', 'Encarnación', 'Revelación de la concepción virginal por obra del Espíritu Santo; Jesús es anunciado como Hijo del Altísimo y heredero eterno del trono de David.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Nazaret' LIMIT 1)),
(3, 'Presentación de Jesús en el Templo y Profecía de Simeón', 'Infancia', '4 a.C.', 'Profecía cumplida', 'Consagración del primogénito al Padre; Simeón lo proclama Luz de las naciones y signo de contradicción cuyo sacrificio redentor atravesará el alma de María.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(4, 'El Niño Jesús perdido y hallado en el Templo', 'Infancia', '8 d.C.', 'Sabiduría / Filiación', 'Primera autoconciencia explícita de su filiación divina: Jesús declara que debe ocuparse en los asuntos de su Padre celestial.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(6, 'Las Tentaciones de Jesús en el Desierto', 'Preparación', '27 d.C.', 'Victoria Mesiánica', 'Cristo actúa como el Nuevo Adán y Nuevo Israel, venciendo las tentaciones de poder y mesianismo terrenal mediante la obediencia fiel a la Palabra de Dios.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Desierto de Judea' LIMIT 1)),
(8, 'Llamado de los Primeros Discípulos', 'Primer Año (Inicio)', '27 d.C.', 'Vocación / Reino', 'Con autoridad soberana, Jesús convoca a pescadores de Galilea para convertirlos en pescadores de hombres y fundamentos de su Iglesia.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Mar de Galilea / Cafarnaúm' LIMIT 1)),
(9, 'El Diálogo Nocturno con Nicodemo', 'Primer Año (Inicio)', '27 d.C.', 'Enseñanza', 'Revelación del nuevo nacimiento del agua y del Espíritu, y del amor salvífico del Padre que entrega a su Hijo Unigénito para la vida eterna.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(10, 'Jesús y la Mujer Samaritana en el Pozo de Jacob', 'Primer Año (Inicio)', '27 d.C.', 'Revelación Mesiánica', 'Superando barreras históricas y religiosas, Jesús se revela abiertamente como el Mesías y fuente de Agua Viva que inaugura el culto en Espíritu y verdad.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Sicar (Pozo de Jacob)' LIMIT 1)),
(11, 'El Sermón de la Montaña (Las Bienaventuranzas)', 'Segundo Año (Popularidad)', '28 d.C.', 'Enseñanza', 'Cristo se presenta como el Nuevo Moisés que no abole la Ley, sino que la lleva a su plenitud con autoridad divina propia ("Pero yo os digo...").', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Monte de las Bienaventuranzas' LIMIT 1)),
(12, 'La Tempestad Calmada', 'Segundo Año (Popularidad)', '28 d.C.', 'Milagro', 'Al reprender el viento y el mar, Jesús ejerce el dominio absoluto sobre las fuerzas de la naturaleza, atributo exclusivo de Yahvé en el Antiguo Testamento.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Mar de Galilea / Cafarnaúm' LIMIT 1)),
(14, 'Curación del Paralítico bajado por el techo', 'Segundo Año (Popularidad)', '28 d.C.', 'Milagro', 'Jesús reivindica la potestad divina de perdonar pecados en la tierra y la demuestra ante los escribas devolviendo la movilidad al paralítico.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Mar de Galilea / Cafarnaúm' LIMIT 1)),
(15, 'La Confesión de Pedro en Cesarea de Filipo', 'Tercer Año (Oposición)', '29 d.C.', 'Revelación Mesiánica', 'Punto culminante de la fe apostólica: Simón Pedro reconoce la identidad profunda de Jesús proclamando: "Tú eres el Cristo, el Hijo del Dios vivo".', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Cesarea de Filipo' LIMIT 1)),
(16, 'La Transfiguración en el Monte', 'Tercer Año (Oposición)', '29 d.C.', 'Teofanía', 'Manifestación anticipada de su gloria divina; Moisés (la Ley) y Elías (los Profetas) dan testimonio de Él mientras el Padre ordena escucharlo.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Monte Tabor' LIMIT 1)),
(17, 'La Resurrección de Lázaro', 'Tercer Año (Oposición)', '30 d.C.', 'Milagro', 'Ante la muerte de su amigo, Jesús manifiesta su compasión humana y su poder divino revelándose como "La Resurrección y la Vida", preludio de su propia Pascua.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Betania' LIMIT 1)),
(18, 'Entrada Triunfal en Jerusalén (Domingo de Ramos)', 'Semana Santa', '30 d.C.', 'Profecía cumplida', 'Cumplimiento de Zacarías 9:9: Jesús entra a la Ciudad Santa aclamado como Hijo de David y Rey pacífico y humilde.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(20, 'La Oración y Agonía en Getsemaní', 'Semana Santa', '30 d.C.', 'Pasión', 'Profunda manifestación de su verdadera humanidad y angustia ante el pecado del mundo, sellada con su obediencia filial: "No se haga mi voluntad, sino la tuya".', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Getsemaní (Monte de los Olivos)' LIMIT 1)),
(21, 'El Juicio ante el Sanedrín y Poncio Pilato', 'Semana Santa', '30 d.C.', 'Pasión', 'Jesús afirma bajo juramento su identidad como Mesías e Hijo de Dios ante el sumo sacerdote, y declara ante Pilato que su Reino no es de este mundo.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Templo de Jerusalén' LIMIT 1)),
(22, 'La Crucifixión y Muerte en el Gólgota', 'Semana Santa', '30 d.C.', 'Sacrificio / Alianza', 'Sacrificio redentor en la cruz donde Cristo entrega su vida por la salvación de todos, perdonando a sus verdugos y suscitando la fe del centurión romano.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Gólgota / Calvario (Jerusalén)' LIMIT 1)),
(23, 'La Resurrección y el Sepulcro Vacío', 'Resurrección y Gloria', '30 d.C.', 'Resurrección', 'Piedra angular de la fe cristiana: Cristo vence definitivamente al pecado y a la muerte resucitando glorioso al tercer día.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Gólgota / Calvario (Jerusalén)' LIMIT 1)),
(24, 'Los Discípulos de Emaús y Aparición a Tomás', 'Resurrección y Gloria', '30 d.C.', 'Resurrección', 'El Resucitado ilumina el sentido cristológico de todas las Escrituras en la fracción del pan y recibe la confesión suprema de Tomás: "¡Señor mío y Dios mío!".', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Camino a Emaús / Cenáculo' LIMIT 1)),
(25, 'La Gran Comisión y la Ascensión al Cielo', 'Resurrección y Gloria', '30 d.C.', 'Glorificación', 'Con autoridad plena en el cielo y en la tierra, Cristo envía a sus discípulos a bautizar a todas las naciones y es exaltado a la derecha del Padre.', (SELECT id FROM ubicaciones WHERE nombre_lugar = 'Getsemaní (Monte de los Olivos)' LIMIT 1));

-- 4. Insertar los pasajes paralelos de los 4 Evangelios para cada una de las 20 historias
INSERT INTO pasajes_biblicos (evento_id, evangelista, cita, texto_resumen) VALUES
-- #1 Anunciación
((SELECT id FROM eventos WHERE orden_cronologico = 1), 'Lucas', 'Lc 1:26-38', 'El ángel Gabriel anuncia a María en Nazaret que concebirá por el Espíritu Santo al Hijo del Altísimo.'),
-- #3 Presentación en el Templo
((SELECT id FROM eventos WHERE orden_cronologico = 3), 'Lucas', 'Lc 2:22-38', 'Simeón toma al Niño en brazos, bendice a Dios por ver al Salvador y profetiza una espada para María.'),
-- #4 Niño Jesús en el Templo
((SELECT id FROM eventos WHERE orden_cronologico = 4), 'Lucas', 'Lc 2:41-52', 'A los doce años dialoga con los maestros en el Templo y responde que debe estar en la casa de su Padre.'),
-- #6 Tentaciones en el Desierto
((SELECT id FROM eventos WHERE orden_cronologico = 6), 'Mateo', 'Mt 4:1-11', 'Tras ayunar cuarenta días, Jesús rechaza tres tentaciones del diablo citando el Deuteronomio.'),
((SELECT id FROM eventos WHERE orden_cronologico = 6), 'Marcos', 'Mc 1:12-13', 'El Espíritu lo impulsa al desierto durante cuarenta días, vivía entre fieras y los ángeles le servían.'),
((SELECT id FROM eventos WHERE orden_cronologico = 6), 'Lucas', 'Lc 4:1-13', 'Lleno del Espíritu Santo, vence las tentaciones en el desierto antes de regresar en su poder a Galilea.'),
-- #8 Llamado de los Primeros Discípulos
((SELECT id FROM eventos WHERE orden_cronologico = 8), 'Mateo', 'Mt 4:18-22', 'Llama a Simón Pedro, Andrés, Santiago y Juan junto al mar de Galilea; dejan las redes al instante.'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), 'Marcos', 'Mc 1:16-20', 'Jesús los llama a seguirlo para hacerlos pescadores de hombres en Galilea.'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), 'Lucas', 'Lc 5:1-11', 'Tras la pesca milagrosa, Pedro cae de rodillas y Jesús le anuncia que pescará hombres.'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), 'Juan', 'Jn 1:35-51', 'Primer encuentro junto al Jordán: Andrés lleva a Simón Pedro ante el Mesías, y se suman Felipe y Natanael.'),
-- #9 Diálogo con Nicodemo
((SELECT id FROM eventos WHERE orden_cronologico = 9), 'Juan', 'Jn 3:1-21', 'Jesús enseña a Nicodemo sobre nacer de nuevo y anuncia que tanto amó Dios al mundo que dio a su Hijo.'),
-- #10 Mujer Samaritana
((SELECT id FROM eventos WHERE orden_cronologico = 10), 'Juan', 'Jn 4:1-42', 'En el pozo de Sicar promete agua viva y declara abiertamente: "Yo soy, el que habla contigo".'),
-- #11 Sermón de la Montaña
((SELECT id FROM eventos WHERE orden_cronologico = 11), 'Mateo', 'Mt 5:1-7:29', 'Proclama las Bienaventuranzas y enseña con autoridad divina superior a la de los escribas.'),
((SELECT id FROM eventos WHERE orden_cronologico = 11), 'Lucas', 'Lc 6:20-49', 'Sermón en el llano con las bienaventuranzas, el amor a los enemigos y la parábola de los dos cimientos.'),
-- #12 Tempestad Calmada
((SELECT id FROM eventos WHERE orden_cronologico = 12), 'Mateo', 'Mt 8:23-27', 'Jesús despierta en la barca, reprende los vientos y el mar, y sobreviene una gran bonanza.'),
((SELECT id FROM eventos WHERE orden_cronologico = 12), 'Marcos', 'Mc 4:35-41', 'Ordena al mar: "¡Calla, enmudece!", y los discípulos se preguntan quién es este a quien obedecen viento y mar.'),
((SELECT id FROM eventos WHERE orden_cronologico = 12), 'Lucas', 'Lc 8:22-25', 'Calma la furia del agua con su palabra y cuestiona la fe de sus discípulos.'),
-- #14 Curación del Paralítico
((SELECT id FROM eventos WHERE orden_cronologico = 14), 'Mateo', 'Mt 9:1-8', 'Perdona primero los pecados del paralítico y luego le ordena levantarse y andar.'),
((SELECT id FROM eventos WHERE orden_cronologico = 14), 'Marcos', 'Mc 2:1-12', 'Descubren el techo en Cafarnaúm; Jesús demuestra que el Hijo del Hombre tiene poder para perdonar pecados.'),
((SELECT id FROM eventos WHERE orden_cronologico = 14), 'Lucas', 'Lc 5:17-26', 'Ante fariseos y doctores de la Ley, sana al paralítico bajado por las tejas y todos glorifican a Dios.'),
-- #15 Confesión de Pedro
((SELECT id FROM eventos WHERE orden_cronologico = 15), 'Mateo', 'Mt 16:13-20', 'Pedro confiesa: "Tú eres el Cristo, el Hijo del Dios vivo", y Jesús le entrega las llaves del Reino.'),
((SELECT id FROM eventos WHERE orden_cronologico = 15), 'Marcos', 'Mc 8:27-30', 'En las aldeas de Cesarea de Filipo, Pedro responde en nombre de todos: "Tú eres el Cristo".'),
((SELECT id FROM eventos WHERE orden_cronologico = 15), 'Lucas', 'Lc 9:18-21', 'Mientras oraba aparte, pregunta quién dice la gente que es Él, y Pedro lo confiesa como el Cristo de Dios.'),
-- #16 Transfiguración
((SELECT id FROM eventos WHERE orden_cronologico = 16), 'Mateo', 'Mt 17:1-9', 'Su rostro resplandece como el sol ante Pedro, Santiago y Juan; la voz del Padre ordena escucharlo.'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), 'Marcos', 'Mc 9:2-10', 'Sus vestiduras se vuelven resplandecientes y conversa con Elías y Moisés en el monte alto.'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), 'Lucas', 'Lc 9:28-36', 'Mientras oraba cambia el aspecto de su rostro y hablan de su partida (éxodo) que iba a cumplir en Jerusalén.'),
-- #17 Resurrección de Lázaro
((SELECT id FROM eventos WHERE orden_cronologico = 17), 'Juan', 'Jn 11:1-44', 'Jesús llora ante la tumba, declara "Yo soy la Resurrección y la Vida" y llama a Lázaro fuera del sepulcro.'),
-- #18 Entrada Triunfal en Jerusalén
((SELECT id FROM eventos WHERE orden_cronologico = 18), 'Mateo', 'Mt 21:1-11', 'Entra montado en un pollino cumpliendo la profecía; la multitud aclama "¡Hosanna al Hijo de David!".'),
((SELECT id FROM eventos WHERE orden_cronologico = 18), 'Marcos', 'Mc 11:1-11', 'Tienden mantos y ramas en el camino bendiciendo el Reino que viene de nuestro padre David.'),
((SELECT id FROM eventos WHERE orden_cronologico = 18), 'Lucas', 'Lc 19:28-44', 'Al acercarse a Jerusalén los discípulos alaban a Dios a grandes voces y Jesús llora por la ciudad.'),
((SELECT id FROM eventos WHERE orden_cronologico = 18), 'Juan', 'Jn 12:12-19', 'La multitud sale a recibirlo con ramas de palma tras oír que había resucitado a Lázaro.'),
-- #20 Oración en Getsemaní
((SELECT id FROM eventos WHERE orden_cronologico = 20), 'Mateo', 'Mt 26:36-46', 'Siente tristeza y angustia mortal, ora tres veces pidiendo que pase el cáliz pero aceptando la voluntad del Padre.'),
((SELECT id FROM eventos WHERE orden_cronologico = 20), 'Marcos', 'Mc 14:32-42', 'Invoca a Dios como "¡Abbá, Padre!" en profunda agonía antes de ser entregado en manos de pecadores.'),
((SELECT id FROM eventos WHERE orden_cronologico = 20), 'Lucas', 'Lc 22:39-46', 'Un ángel del cielo lo conforta mientras su sudor se vuelve como grandes gotas de sangre.'),
((SELECT id FROM eventos WHERE orden_cronologico = 20), 'Juan', 'Jn 18:1', 'Cruza el torrente Cedrón con sus discípulos para entrar en el huerto donde será arrestado.'),
-- #21 Juicio ante Sanedrín y Pilato
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Mateo', 'Mt 26:57-27:26', 'Declara ante Caifás que verán al Hijo del Hombre sentado a la diestra del Poder; Pilato se lava las manos.'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Marcos', 'Mc 14:53-15:15', 'Responde "Yo soy" a la pregunta de si es el Mesías, el Hijo del Bendito; Pilato entrega a Barrabás.'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Lucas', 'Lc 22:66-23:25', 'Es interrogado por el Sanedrín, Pilato y Herodes Antipas, quienes no hallan delito en Él.'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), 'Juan', 'Jn 18:12-19:16', 'Diálogo profundo con Pilato sobre la Verdad y la naturaleza espiritual de su Reino.'),
-- #22 Crucifixión y Muerte
((SELECT id FROM eventos WHERE orden_cronologico = 22), 'Mateo', 'Mt 27:32-56', 'Clama desde la cruz, expira, se rasga el velo del Templo y el centurión confiesa: "Verdaderamente este era Hijo de Dios".'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), 'Marcos', 'Mc 15:21-41', 'Crucificado a la hora tercera; al verlo expirar así, el centurión reconoce su filiación divina.'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), 'Lucas', 'Lc 23:26-49', 'Perdona a quienes lo crucifican, promete el Paraíso al buen ladrón y encomienda su espíritu al Padre.'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), 'Juan', 'Jn 19:17-37', 'Confía a su Madre al discípulo amado, proclama "Todo está cumplido" y de su costado brota sangre y agua.'),
-- #23 Resurrección y Sepulcro Vacío
((SELECT id FROM eventos WHERE orden_cronologico = 23), 'Mateo', 'Mt 28:1-10', 'Un ángel remueve la piedra y Jesús resucitado sale al encuentro de las mujeres diciéndoles "¡Alegraos!".'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), 'Marcos', 'Mc 16:1-8', 'El joven vestido de blanco anuncia en el sepulcro: "Ha resucitado, no está aquí".'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), 'Lucas', 'Lc 24:1-12', 'Dos varones con vestiduras resplandecientes recuerdan su promesa; Pedro corre y halla solo los lienzos.'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), 'Juan', 'Jn 20:1-18', 'Pedro y el discípulo amado ven los lienzos doblados; Jesús llama por su nombre a María Magdalena.'),
-- #24 Emaús y Tomás
((SELECT id FROM eventos WHERE orden_cronologico = 24), 'Lucas', 'Lc 24:13-35', 'Camina con Cleofás y otro discípulo hacia Emaús, explica las Escrituras y lo reconocen al partir el pan.'),
((SELECT id FROM eventos WHERE orden_cronologico = 24), 'Juan', 'Jn 20:24-29', 'Ocho días después muestra sus llagas a Tomás, quien exclama: "¡Señor mío y Dios mío!".'),
-- #25 Gran Comisión y Ascensión
((SELECT id FROM eventos WHERE orden_cronologico = 25), 'Mateo', 'Mt 28:16-20', 'En el monte de Galilea envía a hacer discípulos a todas las gentes bautizándolos en el nombre trinitario.'),
((SELECT id FROM eventos WHERE orden_cronologico = 25), 'Marcos', 'Mc 16:19-20', 'El Señor Jesús es elevado al cielo y se sienta a la derecha de Dios mientras predican por todas partes.'),
((SELECT id FROM eventos WHERE orden_cronologico = 25), 'Lucas', 'Lc 24:50-53', 'Los lleva hasta Betania, alza sus manos para bendecirlos y es llevado al cielo entre gran alegría.');

-- 5. Insertar los nuevos personajes y testigos bíblicos
INSERT INTO personajes (nombre, rol_o_grupo) VALUES
('Arcángel Gabriel', 'Mensajero Celestial'),
('Simeón y Profetisa Ana', 'Testigos del Templo'),
('Nicodemo', 'Fariseo / Discípulo'),
('Mujer Samaritana', 'Interlocutora / Testigo'),
('Santiago el Mayor', 'Apóstol'),
('Moisés y Elías', 'Profetas (Transfiguración)'),
('Lázaro, Marta y María', 'Amigos de Betania'),
('Poncio Pilato y Caifás', 'Autoridades / Juicio'),
('María Magdalena', 'Discípula / Testigo'),
('Centurión Romano', 'Testigo en la Cruz'),
('Tomás Apóstol', 'Apóstol');

-- 6. Vincular personajes y testigos con las 20 historias nuevas
INSERT INTO evento_personaje (evento_id, personaje_id, tipo_participacion) VALUES
((SELECT id FROM eventos WHERE orden_cronologico = 1), (SELECT id FROM personajes WHERE nombre = 'María (Madre de Jesús)' LIMIT 1), 'Destinataria / Madre'),
((SELECT id FROM eventos WHERE orden_cronologico = 1), (SELECT id FROM personajes WHERE nombre = 'Arcángel Gabriel' LIMIT 1), 'Anunciador'),
((SELECT id FROM eventos WHERE orden_cronologico = 3), (SELECT id FROM personajes WHERE nombre = 'María (Madre de Jesús)' LIMIT 1), 'Madre'),
((SELECT id FROM eventos WHERE orden_cronologico = 3), (SELECT id FROM personajes WHERE nombre = 'José de Nazaret' LIMIT 1), 'Padre legal'),
((SELECT id FROM eventos WHERE orden_cronologico = 3), (SELECT id FROM personajes WHERE nombre = 'Simeón y Profetisa Ana' LIMIT 1), 'Profetas testigos'),
((SELECT id FROM eventos WHERE orden_cronologico = 4), (SELECT id FROM personajes WHERE nombre = 'María (Madre de Jesús)' LIMIT 1), 'Madre'),
((SELECT id FROM eventos WHERE orden_cronologico = 4), (SELECT id FROM personajes WHERE nombre = 'José de Nazaret' LIMIT 1), 'Padre legal'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Llamado al apostolado'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Llamado al apostolado'),
((SELECT id FROM eventos WHERE orden_cronologico = 8), (SELECT id FROM personajes WHERE nombre = 'Santiago el Mayor' LIMIT 1), 'Llamado al apostolado'),
((SELECT id FROM eventos WHERE orden_cronologico = 9), (SELECT id FROM personajes WHERE nombre = 'Nicodemo' LIMIT 1), 'Interlocutor'),
((SELECT id FROM eventos WHERE orden_cronologico = 10), (SELECT id FROM personajes WHERE nombre = 'Mujer Samaritana' LIMIT 1), 'Interlocutora / Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 11), (SELECT id FROM personajes WHERE nombre = 'Multitudes' LIMIT 1), 'Oyentes'),
((SELECT id FROM eventos WHERE orden_cronologico = 12), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Testigo en la barca'),
((SELECT id FROM eventos WHERE orden_cronologico = 14), (SELECT id FROM personajes WHERE nombre = 'Multitudes' LIMIT 1), 'Testigos del milagro'),
((SELECT id FROM eventos WHERE orden_cronologico = 15), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Confesor de fe'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), (SELECT id FROM personajes WHERE nombre = 'Santiago el Mayor' LIMIT 1), 'Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 16), (SELECT id FROM personajes WHERE nombre = 'Moisés y Elías' LIMIT 1), 'Aparición celestial'),
((SELECT id FROM eventos WHERE orden_cronologico = 17), (SELECT id FROM personajes WHERE nombre = 'Lázaro, Marta y María' LIMIT 1), 'Protagonistas / Testigos'),
((SELECT id FROM eventos WHERE orden_cronologico = 18), (SELECT id FROM personajes WHERE nombre = 'Multitudes' LIMIT 1), 'Aclamadores'),
((SELECT id FROM eventos WHERE orden_cronologico = 20), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Acompañante'),
((SELECT id FROM eventos WHERE orden_cronologico = 20), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Acompañante'),
((SELECT id FROM eventos WHERE orden_cronologico = 21), (SELECT id FROM personajes WHERE nombre = 'Poncio Pilato y Caifás' LIMIT 1), 'Jueces'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), (SELECT id FROM personajes WHERE nombre = 'María (Madre de Jesús)' LIMIT 1), 'Al pie de la cruz'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Discípulo amado'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), (SELECT id FROM personajes WHERE nombre = 'María Magdalena' LIMIT 1), 'Testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 22), (SELECT id FROM personajes WHERE nombre = 'Centurión Romano' LIMIT 1), 'Confesor al pie de la cruz'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), (SELECT id FROM personajes WHERE nombre = 'María Magdalena' LIMIT 1), 'Primera testigo'),
((SELECT id FROM eventos WHERE orden_cronologico = 23), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Testigo del sepulcro'),
((SELECT id FROM eventos WHERE orden_cronologico = 24), (SELECT id FROM personajes WHERE nombre = 'Tomás Apóstol' LIMIT 1), 'Confesor ("Señor mío y Dios mío")'),
((SELECT id FROM eventos WHERE orden_cronologico = 25), (SELECT id FROM personajes WHERE nombre = 'Simón Pedro' LIMIT 1), 'Enviado'),
((SELECT id FROM eventos WHERE orden_cronologico = 25), (SELECT id FROM personajes WHERE nombre = 'Juan Evangelista' LIMIT 1), 'Enviado');

COMMIT;