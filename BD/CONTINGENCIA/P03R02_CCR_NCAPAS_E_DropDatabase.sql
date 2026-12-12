USE master
GO

/*NOTAS: 
	- Se ejecuta desde master: no se puede eliminar una DB estando conectado a ella.
	- DROP DATABASE no se puede ejecutar dentro de una transacción,
	  por eso este script no se usa GEIN TRANSACTION / COMMIT / ROLLBACK.
	- Se pone la BD en SINGLE_USER WITH ROLLBACK INMEDIATE para cerrar
	  cualquier conexión abierta (otras pestañas de SSMS, jobs, etc.).
*/

BEGIN TRY
	IF EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = 'GenDicCCR')
		BEGIN
			--Cerrar conexiones abiertas a la base de datos
			ALTER DATABASE GenDicCCR SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

			--Eliminar: base de datos GenNovCCR
			DROP DATABASE GenDicCCR;
			PRINT 'Base de datos GenDicCCR eliminada correctamente'
		END
	ELSE
		BEGIN
			PRINT 'La base de datos [GenDicCCR] no existe'
		END
END TRY
BEGIN CATCH
	-- Si  falló el DROP, devolver la BD a modo normal
	IF EXISTS(SELECT 1 FROM master.dbo.sysdatabases WHERE name = 'GenDicCCR')
		ALTER DATABASE GenDicCCR SET MULTI_USER;
		THROW;
END CATCH
GO