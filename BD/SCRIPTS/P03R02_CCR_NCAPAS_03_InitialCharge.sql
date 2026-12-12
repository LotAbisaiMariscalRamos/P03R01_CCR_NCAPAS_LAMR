USE GenDicCCR
GO

/*
P03R01_CCR_NCAPAS_LAMR
AUTO: LAMR
FECHA: 20261130
*/

--CARGA DE DATOS A LAS TABLAS CAMIONES, CHOFERES Y RUTAS
INSERT INTO dbo.Camiones(Matricula, TipoCamion, Modelo, Marca, Capacidad, Kilometraje, Disponibilidad,UrlFoto)
VALUES
	('ABC-123-A', 'Torton', 2020, 'Freightliner', 18000, 125000.5, 1, 'https://admin.freightliner.com.mx/images/46f68d68-593d-464c-aaed-da411e6b688e.png'),
    ('ABC-124-A', 'Trailer', 2022, 'Kenworth', 30000, 85000.2, 1, 'https://http2.mlstatic.com/D_NQ_NP_2X_699821-MLM120009458436_112026-F-tracto-camion-kenworth-t680-ano-2022-cummins-manual-89632.webp'),
	('PUE-452-A', 'Tractocamión', 2022, 'Kenworth', 30000, 125400.5, 1, 'https://http2.mlstatic.com/D_NQ_NP_2X_828606-MLM105915240725_012026-F-kenworth-t880-ano-2022-con-3-meses-de-garantia.webp'),
    ('CDMX-891-B', 'Torton', 2020, 'Freightliner', 15000, 210350.0, 1, 'https://admin.freightliner.com.mx/images/46f68d68-593d-464c-aaed-da411e6b688e.png'),
	('ABC-125-A', 'Rabón', 2019, 'International', 10000, 210500.0, 0, 'https://dicamsa.com.mx/wp-content/uploads/2024/11/SECA1.jpeg'),
	('ABC-126-A', 'Volteo', 2021, 'Mercedes-Benz', 15000, 95000.8, 1, 'https://craescalas.com/wp-content/uploads/2023/09/N106650-A.jpg'),
	('ABC-1234', 'Caja Seca',   2018, 'Volvo',         1000,  120000.50, 1, 'https://refividrio.com/cdn/shop/files/Diseno_sin_titulo_79_d533b1bb-d033-4a7c-8dbb-6d7d2a7dd004.png?v=1761248223&width=2000'),
	('XYZ-5678', 'Refrigerado', 2020, 'Kenworth',      18000,  85000.75, 1, 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642328/images_2_elceq1.jpg'),
	('MEX-123-C', 'Rabón', 2021, 'International', 8000, 98420.8, 0, 'https://http2.mlstatic.com/D_NQ_NP_2X_684601-MLM119747798760_112026-F-camion-international-mv607-2021-con-caja-seca-y-rampa.webp'),
	('PQR-7890', 'Volteo',      2016, 'Mack',          15000, 310750.80, 1, 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642328/images_2_elceq1.jpg'),
	('STU-2345', 'Tanque',      2019, 'Volvo',         30000, 150300.25, 0, 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642328/images_2_elceq1.jpg'),
	('NLE-339-E', 'Plataforma', 2019, 'Mack', 28000, 315800.2, 1, 'https://content.homenetiol.com/2000017/2275064/0x0/df5705b771114fdcabfb7fd692fd6f82.jpg'),
    ('VER-610-F', 'Volteo', 2021, 'Mercedes-Benz', 18000, 142900.7, 0, 'https://craescalas.com/wp-content/uploads/2023/09/N106650-A.jpg'),
	('GHI-3344', 'Plataforma',  2023, 'Freightliner',  26000,  12500.40, 1, 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642328/images_2_elceq1.jpg'),
	('QRO-905-G', 'Refrigerado', 2024, 'Scania', 22000, 18500.0, 1, 'https://alianzaflotillera.com/wp-content/uploads/2024/05/WhatsApp-Image-2024-05-16-at-19.17.51.jpeg'),
    ('GTO-218-H', 'Torton', 2018, 'Isuzu', 12000, 289400.4, 1, 'https://http2.mlstatic.com/D_NQ_NP_2X_718629-MLM105269410459_012026-F-jp5553-torton-6x4-nacional-2018-frht-m2-plataforma-24-pies.webp'),
	('ABC-128-A', 'Caja seca', 2020, 'Kenworth', 25000, 160000.5, 0, 'https://placehold.co/600x400?text=Camion+6'),
	('ABC-129-A', 'Plataforma', 2018, 'International', 22000, 280000.0, 1, 'https://maquinariaw.com.mx/imagenes/INVOICE/2019/18000/CAMION%20PLATAFORMA%20INTERNATIONAL%204300%20(1).JPG'),
	('ABC-130-A', 'Refrigerado', 2022, 'Hino', 12000, 65000.3, 1, 'https://placehold.co/600x400?text=Camion+8'),
	('ABC-143-A', 'Pipa', 2022, 'Kenworth', 24000, 68000.0, 1, 'https://placehold.co/600x400?text=Camion+21'),
	('ABC-144-A', 'Caja seca', 2019, 'Hino', 15000, 205000.5, 1, 'https://placehold.co/600x400?text=Camion+22'),
	('ABC-145-A', 'Plataforma', 2024, 'International', 26000, 18000.0, 1, 'https://placehold.co/600x400?text=Camion+23'),
	('ABC-146-A', 'Refrigerado', 2021, 'Mercedes-Benz', 13000, 115000.2, 0, 'https://placehold.co/600x400?text=Camion+24'),
	('ABC-147-A', 'Torton', 2018, 'Freightliner', 19000, 310000.0, 1, 'https://http2.mlstatic.com/D_NQ_NP_2X_656309-MLM108099976012_032026-F-freightliner-m2-2018-torton-con-mancuernas-nacional.webp'),
	('ABC-148-A', 'Trailer', 2023, 'Kenworth', 36000, 42000.5, 1, 'https://placehold.co/600x400?text=Camion+26'),
	('ABC-149-A', 'Rabón', 2020, 'Isuzu', 9500, 185000.0, 0, 'https://placehold.co/600x400?text=Camion+27'),
	('ABC-150-A', 'Volteo', 2022, 'Hino', 17000, 78000.8, 1, 'https://placehold.co/600x400?text=Camion+28'),
	('ABC-151-A', 'Pipa', 2019, 'International', 22000, 240000.0, 1, 'https://placehold.co/600x400?text=Camion+29'),
	('ABC-152-A', 'Caja seca', 2024, 'Freightliner', 30000, 12000.5, 1, 'https://placehold.co/600x400?text=Camion+30'),
	('ABC-153-A', 'Rabon', 2024, 'Freightliner', 30000, 12000.5, 1, 'https://placehold.co/600x400?text=Camion+30');

	GO

	INSERT INTO dbo.Choferes
	(Nombre, ApPaterno, ApMaterno, Telefono, FechaNacimiento, Licencia, UrlFoto, Disponibilidad)
	VALUES 
		    ('Abisai', 'Mariscal', 'Ramos', '7442280225', '1997-12-30', 'LKO-MAR-001', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Justino', 'Morales', 'Linares', '7423432901', '2000-12-22', 'JM-0178901', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 0),
			('José Luis', 'Ramos', 'Lopez', '2221234569', '1982-11-10', 'LIC-CHO-003', 'https://www.viveusa.mx/resizer/v2/LMHIF45MJFHVHFZRAMBP6VGDWI.jpg?auth=c16522d617ce810ec0efa6f9cb0e8d664923cf86aac5a39a528cb7f7c2ddda8a&smart=true&height=666', 1),
			('Roberto', 'Barreda', 'Torres', '2221234570', '1988-02-05', 'LIC-CHO-004', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 1),
			('Francisco Javier', 'Flores', 'Rivera', '2221234571', '1980-06-18', 'LIC-CHO-005', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 1),
			('Antonio', 'Gómez', 'Díaz', '2221234572', '1992-09-12', 'LIC-CHO-006', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Milton', 'Jimenez', 'Cruz', '2221234573', '1987-01-25', 'LIC-CHO-007', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 1),
			('Alejandro', 'Ortiz', 'Reyes', '2221234574', '1995-03-30', 'LIC-CHO-008', 'https://www.viveusa.mx/resizer/v2/LMHIF45MJFHVHFZRAMBP6VGDWI.jpg?auth=c16522d617ce810ec0efa6f9cb0e8d664923cf86aac5a39a528cb7f7c2ddda8a&smart=true&height=666', 1),
			('Fernando', 'Castillo', 'Vargas', '2221234575', '1983-12-08', 'LIC-CHO-009', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 1),
			('Daniel', 'Jiménez', 'Rojas', '2221234576', '1991-07-14', 'LIC-CHO-010', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 0),
			('Ricardo', 'Mendoza', 'Aguilar', '2221234577', '1986-05-20', 'LIC-CHO-011', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Jorge Alberto', 'Vázquez', 'Romero', '2221234578', '1979-10-03', 'LIC-CHO-012', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 1),
			('Carlos Eduardo', 'Chávez', 'Herrera', '2221234579', '1993-04-27', 'LIC-CHO-013', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 0),
			('Pedro', 'Ramos', 'Medina', '2221234580', '1984-08-16', 'LIC-CHO-014', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 1),
			('Fernando', 'Delgado', 'Núñez', '2221234581', '1989-02-11', 'LIC-CHO-015', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 1),
			('Manuel', 'Cortés', 'Salazar', '2221234582', '1978-07-09', 'LIC-CHO-016', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Andrés Manuel', 'Lopez', 'Obrador', '2221234583', '1994-11-21', 'LIC-CHO-017', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 0),
			('mario', 'Maldonado', 'Silva', '2221234584', '1981-03-17', 'LIC-CHO-018', 'https://www.viveusa.mx/resizer/v2/LMHIF45MJFHVHFZRAMBP6VGDWI.jpg?auth=c16522d617ce810ec0efa6f9cb0e8d664923cf86aac5a39a528cb7f7c2ddda8a&smart=true&height=666', 1),
			('Óscar', 'Peña', 'Campos', '2221234585', '1990-12-29', 'LIC-CHO-019', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 1),
			('Raúl', 'Aguilar', 'Luna', '2221234586', '1986-09-06', 'LIC-CHO-020', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 1),
			('Héctor', 'Soto', 'Márquez', '2221234587', '1983-05-13', 'LIC-CHO-021', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Arturo', 'Bautista', 'Vega', '2221234588', '1992-01-19', 'LIC-CHO-022', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 1),
			('Iván', 'Espinoza', 'Acosta', '2221234589', '1988-10-24', 'LIC-CHO-023', 'https://www.viveusa.mx/resizer/v2/LMHIF45MJFHVHFZRAMBP6VGDWI.jpg?auth=c16522d617ce810ec0efa6f9cb0e8d664923cf86aac5a39a528cb7f7c2ddda8a&smart=true&height=666', 1),
			('Mauricio', 'Fuentes', 'Paredes', '2221234590', '1996-06-07', 'LIC-CHO-024', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 0),
			('Gabriel', 'Campos', 'Miranda', '2221234591', '1980-04-02', 'LIC-CHO-025', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 1),
			('Emilio', 'Vargas', 'Ríos', '2221234592', '1991-08-31', 'LIC-CHO-026', 'https://www.empleate.app/media-v3/img/5257efea-a526-4132-a529-d8f4a3183e23/choferes/Chofer_emple_9.webp', 1),
			('Adrián', 'Navarro', 'León', '2221234593', '1985-12-15', 'LIC-CHO-027', 'https://vansmanzahnos.com.mx/wp-content/uploads/revslider/nuevo/slide-002.jpg', 1),
			('Salvador', 'Romero', 'Castañeda', '2221234594', '1977-02-28', 'LIC-CHO-028', 'https://www.viveusa.mx/resizer/v2/LMHIF45MJFHVHFZRAMBP6VGDWI.jpg?auth=c16522d617ce810ec0efa6f9cb0e8d664923cf86aac5a39a528cb7f7c2ddda8a&smart=true&height=666', 1),
			('Diego', 'Herrera', 'Montes', '2221234595', '1994-07-23', 'LIC-CHO-029', 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642485/images_3_oqqnvk.jpg', 1),
			('Óscar Daniel', 'López', 'Bautista', '2221234596', '1987-11-04', 'LIC-CHO-030', 'https://i0.wp.com/conductoresplus.mx/wp-content/uploads/2021/01/Bolsa-de-empleo-para-Choferes-Uber.jpg?w=626&ssl=1', 1);
	GO

	INSERT INTO dbo.Rutas
	(IdChofer, IdCamion, Origen, Destino, FechaSalida, FechaLlegada, ATiempo, Distancia)
	VALUES
		(1,  1,  'CDMX',				 'Acapulco',			   '2026-12-01 06:00', '2026-12-01 11:30', 1, 800.00),
		(2,  2,  'Monterrey',			 'Saltillo',		       '2026-12-02 08:00', '2026-12-02 09:45', 1,  85.3),
		(3,  3,  'Querétaro',			 'León',				   '2026-12-03 07:30', '2026-12-03 10:15', 1, 190.0),
		(4,  5,  'Puebla',				 'Veracruz',			   '2026-12-04 05:00', '2026-12-04 09:40', 1, 290.7),
		(5,  7,  'Guadalajara',			 'Tepic',				   '2026-12-05 09:00', '2026-12-05 12:50', 1, 215.2),
		(6,  8,  'CDMX',				 'Querétaro',			   '2026-12-06 06:30', '2026-12-06 09:20', 1, 215.4),
		(7,  9,  'Monterrey',			 'Nuevo Laredo',		   '2026-12-07 04:00', '2026-12-07 07:30', 0, 225.8),
		(8, 11, 'Mérida',				 'Cancún',				   '2026-12-08 06:00', '2026-12-08 10:20', 1, 305.0),
		(9, 12, 'Guadalajara',			 'Morelia',				   '2026-12-09 07:00', '2026-12-09 11:45', 1, 280.6),
		(10, 13, 'San Luis Potosí',		 'Aguascalientes',	       '2026-12-10 08:15', '2026-12-10 11:30', 0, 170.9),
		(11, 15, 'Veracruz',			 'Xalapa',				   '2026-12-11 10:00', '2026-12-11 12:10', 1, 105.4),
		(12, 16, 'Monterrey',		     'CDMX',	   '2026-12-12 03:00', '2026-12-12 15:30', 1, 910.2),
		(13, 17, 'Tijuana',				 'Mexicali',			   '2026-12-13 07:00', '2026-12-13 09:50', 1, 180.3),
		(14, 18, 'Hermosillo',		     'Ciudad Obregón',		   '2026-12-14 06:00', '2026-12-14 09:00', 0, 255.7),
		(15, 20, 'Querétaro',		     'CDMX',	   '2026-12-15 05:30', '2026-12-15 08:40', 1, 215.4),
		(16, 1,  'León',			     'Guadalajara',			   '2026-12-16 09:30', '2026-12-16 13:10', 1, 220.1),
		(17,  2,  'Toluca',		         'Morelia',				   '2026-12-17 06:45', '2026-12-17 10:30', 1, 240.8),
		(18,  4,  'Saltillo',			 'Torreón',				   '2026-12-18 07:00', '2026-12-18 10:35', 0, 275.6),
		(19,  5,  'Oaxaca',			     'Puebla',				   '2026-12-19 05:00', '2026-12-19 10:15', 1, 340.2),
		(20,  7,  'Chihuahua',			 'Ciudad Juárez',		   '2026-12-20 06:00', '2026-12-20 10:00', 1, 370.5),
		(21,  1,  'Puebla',          'CDMX', '2026-12-01 06:00:00', '2026-12-01 08:30:00', 1, 135.50),
		(22,  2,  'Puebla',          'Veracruz, VER',          '2026-12-02 05:30:00', '2026-12-02 09:45:00', 0, 275.00),
		(23,  3,  'CDMX',				 'Querétaro, QRO',        '2026-12-03 07:00:00', '2026-12-03 10:20:00', 0, 215.80),
		(24,  4,  'Puebla, PUE',          'Oaxaca, OAX',            '2026-12-04 04:00:00', '2026-12-04 08:50:00', 1, 340.20),
		(25,  5,  'Guadalajara',     'Monterrey, NL',          '2026-12-05 06:00:00', '2026-12-05 16:30:00', 1, 790.00),
		(26,  6,  'Puebla',          'Toluca, MEX',            '2026-12-06 08:15:00', '2026-12-06 11:40:00', 0, 198.40),
		(27,  7,  'Querétaro',		    'San Luis Potosí',   '2026-12-07 09:00:00', '2026-12-07 11:30:00', 1, 205.00),
		(28,  8,  'Puebla',				 'Cuernavaca',        '2026-12-08 07:30:00', '2026-12-08 10:00:00', 1, 155.60),
		(29, 9,  'Veracruz',			 'Villahermosa',      '2026-12-09 05:00:00', '2026-12-09 11:15:00', 1, 475.30),
		(30, 10, 'Puebla',				 'León',              '2026-12-10 04:30:00', '2026-12-10 11:20:00', 0, 510.75);
	GO