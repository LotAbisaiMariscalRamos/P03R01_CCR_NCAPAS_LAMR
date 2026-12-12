USE GenDicCCR;
GO

SET NOCOUNT ON;

-- Configuración de cantidades a generar (puedes subir @TotalRutas a 1000000 si lo deseas)
DECLARE @TotalCamiones  INT = 1000000;
DECLARE @TotalChoferes  INT = 1000000;
DECLARE @TotalRutas     INT = 1000000;
DECLARE @TamanoLote     INT = 1000000;

DECLARE @Insertados     INT;
DECLARE @Filas          INT;

-- ============================================================================
-- 1. POBLAR TABLA: dbo.Camiones
-- ============================================================================
PRINT 'Iniciando inserción en dbo.Camiones...';
SET @Insertados = 0;

WHILE @Insertados < @TotalCamiones
BEGIN
    DECLARE @LoteActualCamiones INT = CASE WHEN (@TotalCamiones - @Insertados) < @TamanoLote 
                                           THEN (@TotalCamiones - @Insertados) 
                                           ELSE @TamanoLote END;

    ;WITH Base AS (
        SELECT TOP (@LoteActualCamiones)
               ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    ),
    Rnd AS (
        SELECT n,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 5       AS rTipo,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 27      AS rModelo,     -- 2000 a 2026
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rMarca,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 25001   AS rCapacidad,  -- 1000 a 26000 kg
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 500000  AS rKm,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 2       AS rDisp
        FROM Base
    )
    INSERT INTO dbo.Camiones (Matricula, TipoCamion, Modelo, Marca, Capacidad, Kilometraje, Disponibilidad, UrlFoto)
    SELECT
        CONCAT('MAT-', RIGHT('0000000' + CAST(@Insertados + n AS VARCHAR(10)), 7)),
        CASE rTipo WHEN 0 THEN 'Trailer' WHEN 1 THEN 'Torton' WHEN 2 THEN 'Rabon'
                   WHEN 3 THEN 'Plataforma' ELSE 'Caja Seca' END,
        2000 + rModelo,
        CASE rMarca WHEN 0 THEN 'Kenworth' WHEN 1 THEN 'Freightliner' WHEN 2 THEN 'Volvo'
                    WHEN 3 THEN 'International' WHEN 4 THEN 'Scania' ELSE 'Mercedes-Benz' END,
        rCapacidad + 1000,
        CAST(rKm + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % 100) / 100.0 AS FLOAT),
        CAST(rDisp AS BIT),
        CONCAT('https://ejemplo.com_', @Insertados + n, '.jpg')
    FROM Rnd;

    SET @Filas = @@ROWCOUNT;
    IF @Filas = 0 BREAK;

    SET @Insertados += @Filas;
    PRINT 'Camiones insertados: ' + CAST(@Insertados AS VARCHAR(20));
END;
GO

-- ============================================================================
-- 2. POBLAR TABLA: dbo.Choferes
-- ============================================================================
SET NOCOUNT ON;
DECLARE @TotalChoferes  INT = 10000;
DECLARE @TamanoLote     INT = 100000;
DECLARE @Insertados     INT = 0;
DECLARE @Filas          INT;

PRINT 'Iniciando inserción en dbo.Choferes...';

WHILE @Insertados < @TotalChoferes
BEGIN
    DECLARE @LoteActualChoferes INT = CASE WHEN (@TotalChoferes - @Insertados) < @TamanoLote 
                                           THEN (@TotalChoferes - @Insertados) 
                                           ELSE @TamanoLote END;

    ;WITH Base AS (
        SELECT TOP (@LoteActualChoferes)
               ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    ),
    Rnd AS (
        SELECT n,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rNom,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rApPat,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rApMat,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 8999999 AS rTel,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 14600   AS rDiasEdad,   -- Entre 20 y 60 años aprox.
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 2       AS rDisp,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 525600  AS rMinReg
        FROM Base
    )
    INSERT INTO dbo.Choferes (Nombre, ApPaterno, ApMaterno, Telefono, FechaNacimiento, Licencia, UrlFoto, Disponibilidad, FechaRegistro)
    SELECT
        CASE rNom WHEN 0 THEN 'Juan' WHEN 1 THEN 'Carlos' WHEN 2 THEN 'Luis'
                  WHEN 3 THEN 'Miguel' WHEN 4 THEN 'Jose' ELSE 'Pedro' END,
        CASE rApPat WHEN 0 THEN 'Garcia' WHEN 1 THEN 'Hernandez' WHEN 2 THEN 'Lopez'
                    WHEN 3 THEN 'Martinez' WHEN 4 THEN 'Gonzalez' ELSE 'Perez' END,
        CASE rApMat WHEN 0 THEN 'Rodriguez' WHEN 1 THEN 'Sanchez' WHEN 2 THEN 'Ramirez'
                    WHEN 3 THEN 'Cruz' WHEN 4 THEN 'Flores' ELSE 'Gomez' END,
        CONCAT('222', RIGHT('0000000' + CAST(1000000 + rTel AS VARCHAR(10)), 7)),
        DATEADD(DAY, -(7300 + rDiasEdad), CAST(GETDATE() AS DATE)),
        CONCAT('LIC-FED-', RIGHT('0000000' + CAST(@Insertados + n AS VARCHAR(10)), 7)),
        CONCAT('https://ejemplo.com_', @Insertados + n, '.jpg'),
        CAST(rDisp AS BIT),
        DATEADD(MINUTE, -rMinReg, GETDATE())
    FROM Rnd;

    SET @Filas = @@ROWCOUNT;
    IF @Filas = 0 BREAK;

    SET @Insertados += @Filas;
    PRINT 'Choferes insertados: ' + CAST(@Insertados AS VARCHAR(20));
END;
GO

-- ============================================================================
-- 3. POBLAR TABLA: dbo.Rutas (Respeta las llaves foráneas existentes)
-- ============================================================================
SET NOCOUNT ON;
DECLARE @TotalRutas     INT = 100000;
DECLARE @TamanoLote     INT = 100000;
DECLARE @Insertados     INT = 0;
DECLARE @Filas          INT;

-- Obtenemos los rangos reales de IDs existentes para evitar errores de Foreign Key
DECLARE @MinChofer INT, @MaxChofer INT, @RangoChofer INT;
DECLARE @MinCamion INT, @MaxCamion INT, @RangoCamion INT;

SELECT @MinChofer = MIN(IdChofer), @MaxChofer = MAX(IdChofer) FROM dbo.Choferes;
SELECT @MinCamion = MIN(IdCamion), @MaxCamion = MAX(IdCamion) FROM dbo.Camiones;

SET @RangoChofer = ISNULL(@MaxChofer - @MinChofer + 1, 0);
SET @RangoCamion = ISNULL(@MaxCamion - @MinCamion + 1, 0);

IF @RangoChofer = 0 OR @RangoCamion = 0
BEGIN
    PRINT 'Error: Deben existir registros en Choferes y Camiones antes de insertar Rutas.';
    RETURN;
END

PRINT 'Iniciando inserción en dbo.Rutas...';

WHILE @Insertados < @TotalRutas
BEGIN
    DECLARE @LoteActualRutas INT = CASE WHEN (@TotalRutas - @Insertados) < @TamanoLote 
                                        THEN (@TotalRutas - @Insertados) 
                                        ELSE @TamanoLote END;

    ;WITH Base AS (
        SELECT TOP (@LoteActualRutas)
               ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    ),
    Rnd AS (
        SELECT n,
               @MinChofer + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % @RangoChofer) AS rIdChofer,
               @MinCamion + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % @RangoCamion) AS rIdCamion,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rOrigen,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 6       AS rDestino,
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 525600  AS rMinSalida,    -- Último año
               60 + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % 1440) AS rDuracionMin, -- Viaje de 1 a 25 hrs
               (CHECKSUM(NEWID()) & 0x7FFFFFFF) % 2       AS rATiempo,
               50 + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % 1500) AS rDistancia
        FROM Base
    ),
    FechasCalculadas AS (
        SELECT *,
               DATEADD(MINUTE, -rMinSalida, GETDATE()) AS fSalida
        FROM Rnd
    )
    INSERT INTO dbo.Rutas (IdChofer, IdCamion, Origen, Destino, FechaSalida, FechaLlegada, ATiempo, Distancia, FechaRegistro)
    SELECT
        rIdChofer,
        rIdCamion,
        CASE rOrigen WHEN 0 THEN 'Puebla, PUE' WHEN 1 THEN 'Ciudad de Mexico, CDMX' WHEN 2 THEN 'Monterrey, NL'
                     WHEN 3 THEN 'Guadalajara, JAL' WHEN 4 THEN 'Queretaro, QRO' ELSE 'Veracruz, VER' END,
        CASE rDestino WHEN 0 THEN 'Merida, YUC' WHEN 1 THEN 'Tijuana, BC' WHEN 2 THEN 'Leon, GTO'
                      WHEN 3 THEN 'Toluca, MEX' WHEN 4 THEN 'San Luis Potosi, SLP' ELSE 'Cancun, QROO' END,
        fSalida,
        DATEADD(MINUTE, rDuracionMin, fSalida), -- Asegura que FechaLlegada sea posterior a FechaSalida
        CAST(rATiempo AS BIT),
        CAST(rDistancia + ((CHECKSUM(NEWID()) & 0x7FFFFFFF) % 100) / 100.0 AS FLOAT),
        DATEADD(MINUTE, rDuracionMin + 10, fSalida)
    FROM FechasCalculadas;

    SET @Filas = @@ROWCOUNT;
    IF @Filas = 0 BREAK;

    SET @Insertados += @Filas;
    PRINT 'Rutas insertadas: ' + CAST(@Insertados AS VARCHAR(20));
END;

PRINT 'Proceso completo terminado.';
GO

