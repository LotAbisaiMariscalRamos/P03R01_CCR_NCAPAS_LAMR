USE GenDicCCR
GO

--CONSULTAS GENERALES

--CONSULTA LA BD
SELECT NAME AS BaseDeDatos FROM sys.databases ORDER BY NAME;

--SP_HELP 'Camiones'
--SP_HELP 'Choferes'
--SP_HELP 'Rutas'


SELECT * FROM Camiones;
EXEC sp_helptext 'dbo.Insert_Camion';
EXEC sp_helptext 'dbo.Listar_Camiones';
SELECT * FROM Choferes;
SELECT * FROM Rutas;
USE GenDicCCR;
GO
EXEC dbo.Listar_Camiones;

SELECT * FROM Camiones ORDER BY IdCamion DESC

SELECT TOP 14 * FROM Choferes
SELECT COUNT(*) FROM Choferes

--CONSULTAR SP EN CIERTA BD

SELECT NAME AS Procedimiento FROM sys.procedures ORDER BY NAME;

SELECT NAME AS tablas FROM sys.tables ORDER BY NAME;

--CONSULTAS VISTAS VW

SELECT * FROM VWCamiones;
SELECT * FROM VWChoferes;
SELECT * FROM VWRutas;

--INSERT CAMIONES

EXEC dbo.Insert_Camion 
	@Matricula = 'Pcb-1002',
	@TipoCamion = 'Torton',
	@Modelo = 2020,
	@Marca = 'Kenworth',
	@Capacidad = 15000,
	@Kilometraje = 45000.5,
	@Disponibilidad = 1,
	@UrlFoto = 'https://res.cloudinary.com/dvumekkba/image/upload/v1793642328/images_2_elceq1.jpg'
GO

EXEC dbo.Select_Camion 
	@Matricula = 'Pcb-1002'
GO

--INSERTAR RUTAS

PRINT '---2.3INSERTAR RUTAS: DEBE FALLAR CHOFER Y CAMION YA QUE TIENEN UNA RUTA ASIGNADA)---';
BEGIN TRY
	DECLARE @IdChoferDup INT = (SELECT IdChofer FROM dbo.Choferes WHERE Licencia = 'LIC-001');
	DECLARE @IdCamionDup INT = (SELECT IdCamion FROM dbo.Camiones WHERE Matricula = 'PBA-1001');
	EXEC dbo.Insert_Rutas
	@IdChofer				=@IdChoferDup,
	@IdCamion				=@IdCamionDup,
	@Origen					='Puebla',
	@Destino				='Oaxaca',
	@FechaSalida			='2026-12-28 08:00',
	@FechaLlegada			='2026-12-28 14:00',
	@ATiempo				=1,
	@Distancia				=350
END TRY
BEGIN CATCH
	PRINT 'ERROR INESPERADO:' +ERROR MESSAGE();
GO

PRINT '--- 2.10 Update_Rutas_ Caso Valido --';
DECLARE @IdRutaUpd INT = (SELECT TOP 1 IdRuta FROM dbo.Rutas WHERE Destino = 'CDMX');
DECLARE @IdChoferUpd INT = (SELECT IdChofer FROM dbo.Choferes WHERE Licencia = 'LKO-MAR-001');
DECLARE @IdCamionUpd INT = (SELECT IdCamion FROM dbo.Camiones WHERE Matricula = 'ABC-123-A');
EXEC dbo.Update_Rutas
	@IdChofer				=@IdChoferUpd,
	@IdCamion				=@IdCamionUpd,
	@Origen					='Puebla',
	@Destino				='Queretaro',
	@FechaSalida			='2026-12-27 08:00',
	@FechaLlegada			='2026-12-27 10:30',
	@ATiempo				=1,
	@Distancia				=190
GO

PRINT '--- 4.4 UPDATE_CHOFERES: CASO VALIDO--';
DECLARE @IdChoferUpd2 INT = (SELECT IdChofer FROM dbo.Choferes WHERE Licencia = 'LIC-CHO-007');
EXEC dbo.UpDate_Choferes
	@IdChofer				=@IdChoferUpd2,
	@Nombre					='Cabo',
	@ApPaterno				='Martinez',
	@ApMaterno				='Palacios',
	@Telefono				='223344556677',
	@FechaNacimiento		='1999-12-22',
	@Licencia				='CMP-123-ABC',
	@UrlFoto				='https://ejemplo.com/chofer50_upd.jpg',
	@Disponibilidad			=0
GO

PRINT '--4.5 UPDATE_CHOFERES: DEBE FALLAR(ID INEXISTENTE)--';
BEGIN TRY
	EXEC dbo.Update_Choferes
		@IdChofer				=99999,
		@Nombre					='X',
		@ApPaterno				='Y',
		@ApMaterno				='Z',
		@Telefono				='000000000',
		@FechaNacimiento		='1999-12-12',
		@Licencia				='LIC-999',
		@UrlFoto				='https://ejemplo.com/choferError_x.jpg',
		@Disponibilidad			=1;
END TRY
BEGIN CATCH
	PRINT 'ERROR ESPERADO: ' +ERROR_MESSAGE();
END CATCH
GO

PRINT '--4.6 DELETE_CHOFER: DEBE FALLAR SI SIGUE TENIENDO UNA RUTA ACTIVA(INTEGRIDAD REFERENCIAL)--';
BEGIN TRY
	DECLARE @IdChoferConRuta INT = (SELECT IdChofer FROM dbo.Choferes WHERE Licencia = 'JM-0178901');
	EXEC dbo.Delete_Chofer @IdChofer = @IdChoferConRuta;
END TRY
BEGIN CATCH
	PRINT 'ERROR ESPERADO(SI HAY FK SIN CASCADA): '+ERROR_MESSAGE();
END CATCH
GO

