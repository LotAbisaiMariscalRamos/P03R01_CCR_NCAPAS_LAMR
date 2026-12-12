Use GenDicCCR
GO

/*
P03R01_CCR_NCAPAS_LAMR
AUTO: LAMR
FECHA: 20261201
*/

--VISTAS ENCAPSULADAS (CAMIONES, CHOFERES Y RUTAS)

CREATE OR ALTER VIEW dbo.VWCamiones AS SELECT
	IdCamion, Matricula, TipoCamion, Modelo, Marca, Capacidad, Kilometraje, UrlFoto
	FROM dbo.Camiones WHERE Disponibilidad = 1;
GO

CREATE OR ALTER VIEW dbo.VWChoferes AS SELECT 
	IdChofer, Nombre, ApPaterno, ApMaterno, Telefono, FechaNacimiento,
	Licencia, UrlFoto, FechaRegistro
	FROM dbo.Choferes WHERE Disponibilidad =1;
GO

CREATE OR ALTER VIEW dbo.VWRutas AS SELECT
IdRuta, IdChofer, IdCamion, Origen, Destino, FechaSalida, FechaLlegada, Distancia, FechaRegistro
FROM dbo.Rutas WHERE ATiempo = 1;
GO