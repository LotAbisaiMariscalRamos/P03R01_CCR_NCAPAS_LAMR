USE GenDicCCR
GO
/*
P03R01_CCR_NCAPAS_LAMR
AUTO: LAMR
FECHA: 20261130
*/

--CREACIÓN DE LAS TABLAS CAMIONES, CHOFERES Y RUTAS
IF NOT EXISTS (
	SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'dbo'
		AND TABLE_NAME = 'Camiones'
)
BEGIN
	CREATE TABLE dbo.Camiones
	(
		IdCamion INT IDENTITY(1,1) PRIMARY KEY,
		Matricula VARCHAR(50) NOT NULL,
		TipoCamion VARCHAR(50) NOT NULL,
		Modelo INT NOT NULL,
		Marca VARCHAR(50) NOT NULL,
		Capacidad INT NOT NULL,
		Kilometraje FLOAT NOT NULL,
		Disponibilidad BIT NOT NULL,
		UrlFoto VARCHAR(255) NOT NULL
		);
		PRINT 'Tabla Camiones creada correctamente-';
	END
	ELSE
		PRINT 'La tabla dbo.Camiones ya existe';
	GO


	
IF NOT EXISTS (
	SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'dbo'
		AND TABLE_NAME = 'Choferes'
)
BEGIN
	CREATE TABLE dbo.Choferes
	(
		IdChofer INT IDENTITY(1,1)PRIMARY KEY,
		Nombre VARCHAR(100) NOT NULL,
		ApPaterno VARCHAR(100) NOT NULL,
		ApMaterno VARCHAR(100) NOT NULL,
		Telefono VARCHAR(15) NOT NULL,
		FechaNacimiento DATE NOT NULL,
		Licencia VARCHAR(255) NOT NULL,
		UrlFoto VARCHAR(255) NOT NULL,
		Disponibilidad BIT NOT NULL,
		FechaRegistro DATETIME NOT NULL
			CONSTRAINT DF_Choferes_FechaRegistro DEFAULT GETDATE()
	);
	PRINT 'Tabla Choferes creada correctamente';
	END
	ELSE
		PRINT 'La tabla dbo.Choferes ya existe';
	GO	
	
IF NOT EXISTS (
SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'dbo'
		AND TABLE_NAME = 'Rutas'
)
BEGIN
	CREATE TABLE dbo.Rutas
	(
	IdRuta INT IDENTITY(1,1) PRIMARY KEY,
	IdChofer INT NOT NULL,
	IdCamion INT NOT NULL,
	Origen VARCHAR(200) NOT NULL,
	Destino VARCHAR(200) NOT NULL,
	FechaSalida DATETIME NOT NULL,
	FechaLlegada DATETIME NOT NULL,
	ATiempo BIT NOT NULL,
	Distancia FLOAT NOT NULL,
	FechaRegistro DATETIME NOT NULL
		CONSTRAINT DF_Rutas_FechaRegistro DEFAULT GETDATE(),

		CONSTRAINT FK_Rutas_Choferes
			FOREIGN KEY (IdChofer)
			REFERENCES dbo.Choferes (IdChofer),

			CONSTRAINT FK_Rutas_Camiones
				FOREIGN KEY (IdCamion)
				REFERENCES dbo.Camiones (IdCamion)
		);
		PRINT 'Tabla Rutas creada correctamente';
	END
	ELSE
		PRINT 'La tabla dbo.Rutas ya existe';
	GO