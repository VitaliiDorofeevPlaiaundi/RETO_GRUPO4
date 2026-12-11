-- =============================================================
-- 02-datos-prueba.sql · Datos de prueba
-- Ejecutar DESPUÉS de 01-esquema.sql
-- Ejecución: mysql -u root -p <nombre_bd> < bbdd/sql/02-datos-prueba.sql
-- =============================================================
-- LAB 03: sustituid este contenido por vuestros datos de prueba.
-- No incluyáis datos personales ni contraseñas reales.

INSERT INTO usuarios (DocID, Nombre, Contraseña, Afiliacion, CorreoElectronico, Informacion, IDLider) VALUES
('100000001', 'Aitor', 'passAitor1', 'Euskal Encounter', 'aitor@gmail.com', 'Coordinador general de la Euskal Encounter.', NULL),
('100000002', 'Maialen', 'passMaialen2', NULL, 'maialen@gmail.com', 'Organizadora de actividades.', '100000001'),
('100000003', 'Unai', 'passUnai3', 'Universidad del Pais Vasco', 'unai@gmail.com', 'Participante interesado en programacion.', '100000001'),
('100000004', 'Irati', 'passIrati4', NULL, 'irati@gmail.com', 'Aficionada a los videojuegos.', '100000002'),
('100000005', 'Iker', 'passIker5', 'Club Gaming Bilbao', 'iker@gmail.com', 'Jugador competitivo de videojuegos.', '100000003'),
('100000006', 'Nerea', 'passNerea6', NULL, 'nerea@gmail.com', 'Participante en actividades tecnologicas.', '100000002'),
('100000007', 'Gorka', 'passGorka7', 'Comunidad Linux Euskadi', 'gorka@gmail.com', 'Especialista en sistemas Linux.', '100000003'),
('100000008', 'Ane', 'passAne8', NULL, 'ane@gmail.com', 'Interesada en diseno digital y arte.', '100000006'),
('100000009', 'Mikel', 'passMikel9', 'Asociacion de Robotica', 'mikel@gmail.com', 'Participante en competiciones de robotica.', '100000007'),
('100000010', 'Leire', 'passLeire10', NULL, 'leire@gmail.com', 'Colaboradora en actividades de la Euskal Encounter.', '100000001');

INSERT INTO eventos (Inicio, Fin, Ubicacion, Descripcion, Tipo, Titulo) VALUES
('2027-07-23 10:00:00', '2027-07-23 12:00:00', 'Sala 1', 'Competicion de videojuegos de estrategia entre participantes.', 'Torneo', 'Torneo de Estrategia'),
('2027-07-23 16:00:00', '2027-07-23 18:00:00', 'Sala 2', 'Charla sobre los avances recientes en inteligencia artificial.', 'Charla', 'Inteligencia Artificial'),
('2027-07-24 10:00:00', '2027-07-24 13:00:00', 'Sala 3', 'Competicion de programacion en equipos.', 'Torneo', 'Hackathon Euskal'),
('2027-07-24 17:00:00', '2027-07-24 19:00:00', 'Sala 4', 'Charla sobre seguridad informatica y proteccion de datos.', 'Charla', 'Ciberseguridad'),
('2027-07-25 09:00:00', '2027-07-25 12:00:00', 'Sala 5', 'Exposicion de ordenadores personalizados y componentes.', 'Otros', 'Exposicion Hardware'),
('2027-07-25 16:00:00', '2027-07-25 18:00:00', 'Sala 1', 'Torneo de videojuegos de lucha.', 'Torneo', 'Torneo Fighting Games'),
('2027-07-26 10:00:00', '2027-07-26 12:00:00', 'Sala 2', 'Charla sobre desarrollo de videojuegos independientes.', 'Charla', 'Desarrollo Indie'),
('2027-07-26 16:00:00', '2027-07-26 19:00:00', 'Sala 3', 'Competicion de robotica entre participantes.', 'Torneo', 'Torneo Robotica'),
('2027-07-27 10:00:00', '2027-07-27 12:00:00', 'Sala 4', 'Charla sobre software libre y distribuciones Linux.', 'Charla', 'Software Libre'),
('2027-07-27 16:00:00', '2027-07-27 18:00:00', 'Sala 5', 'Actividad de clausura y entrega de premios.', 'Otros', 'Clausura Euskal');

INSERT INTO invitados (DocID, Nombre, Apellidos, Telefono, Informacion) VALUES
('200000001', 'Jon', 'Etxeberria', '600123456789', 'Desarrollador profesional de videojuegos.'),
('200000002', 'Miren', 'Agirre', '600123456790', 'Investigadora especializada en inteligencia artificial.'),
('200000003', 'Ander', 'Zabala', '600123456791', 'Ingeniero de software y programador.'),
('200000004', 'Nahia', 'Goikoetxea', '600123456792', 'Especialista en ciberseguridad.'),
('200000005', 'Julen', 'Arrieta', '600123456793', 'Experto en montaje de ordenadores y hardware.'),
('200000006', 'Oihane', 'Mendizabal', '600123456794', 'Jugadora profesional de videojuegos de lucha.'),
('200000007', 'Eneko', 'Urrutia', '600123456795', 'Desarrollador independiente de videojuegos.'),
('200000008', 'Garazi', 'Ibarrola', '600123456796', 'Ingeniera especializada en robotica.'),
('200000009', 'Asier', 'Lasa', '600123456797', 'Administrador de sistemas Linux.'),
('200000010', 'Uxue', 'Aldazabal', '600123456798', 'Organizadora de eventos tecnologicos.');

INSERT INTO asientos (Posicion, IDReserva, IDOcupa) VALUES
('A001', '100000001', '100000001'),
('A002', '100000002', '100000002'),
('A003', '100000003', '100000003'),
('A004', '100000004', '100000004'),
('A005', '100000005', '100000005'),
('B001', '100000006', '100000006'),
('B002', '100000007', '100000007'),
('B003', '100000008', '100000008'),
('B004', '100000009', '100000009'),
('B005', '100000010', '100000010');

INSERT INTO eventos_usuarios (Inicio, Fin, Ubicacion, DocIDUsuario) VALUES
('2027-07-23 10:00:00', '2027-07-23 12:00:00', 'Sala 1', '100000001'),
('2027-07-23 16:00:00', '2027-07-23 18:00:00', 'Sala 2', '100000002'),
('2027-07-24 10:00:00', '2027-07-24 13:00:00', 'Sala 3', '100000003'),
('2027-07-24 17:00:00', '2027-07-24 19:00:00', 'Sala 4', '100000004'),
('2027-07-25 09:00:00', '2027-07-25 12:00:00', 'Sala 5', '100000005'),
('2027-07-25 16:00:00', '2027-07-25 18:00:00', 'Sala 1', '100000006'),
('2027-07-26 10:00:00', '2027-07-26 12:00:00', 'Sala 2', '100000007'),
('2027-07-26 16:00:00', '2027-07-26 19:00:00', 'Sala 3', '100000008'),
('2027-07-27 10:00:00', '2027-07-27 12:00:00', 'Sala 4', '100000009'),
('2027-07-27 16:00:00', '2027-07-27 18:00:00', 'Sala 5', '100000010');

INSERT INTO eventos_invitados (Inicio, Fin, Ubicacion, DocIDInvitado) VALUES
('2027-07-23 10:00:00', '2027-07-23 12:00:00', 'Sala 1', '200000001'),
('2027-07-23 16:00:00', '2027-07-23 18:00:00', 'Sala 2', '200000002'),
('2027-07-24 10:00:00', '2027-07-24 13:00:00', 'Sala 3', '200000003'),
('2027-07-24 17:00:00', '2027-07-24 19:00:00', 'Sala 4', '200000004'),
('2027-07-25 09:00:00', '2027-07-25 12:00:00', 'Sala 5', '200000005'),
('2027-07-25 16:00:00', '2027-07-25 18:00:00', 'Sala 1', '200000006'),
('2027-07-26 10:00:00', '2027-07-26 12:00:00', 'Sala 2', '200000007'),
('2027-07-26 16:00:00', '2027-07-26 19:00:00', 'Sala 3', '200000008'),
('2027-07-27 10:00:00', '2027-07-27 12:00:00', 'Sala 4', '200000009'),
('2027-07-27 16:00:00', '2027-07-27 18:00:00', 'Sala 5', '200000010');