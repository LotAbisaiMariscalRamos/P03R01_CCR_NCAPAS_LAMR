@echo off
rem This batch file is used to run all contingency scripts in the currente directory
rem Los scripts se ejecutan en orden inverso a la instalacion (A -> G).
setlocal

rem Get the current directory
set "SERVER=localhost"
set "AUTH=-E"
set "SQLCMD=sqlcmd -f 65001"
set "SCRIPTS_DIR=%~dp0"

rem Cambia el nombre de la base de datos en el script
set "DB=GenDicCCR"


echo =======
echo ejecutando contingencia A: eliminacion de los SP
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P03R02_CCR_NCAPAS_A_ContingenciaSP.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia A ejecutado con exito

echo .
echo =======
echo ejecutando contingencia B: eliminacion de la vistas
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P03R02_CCR_NCAPAS_B_ContingenciaVistas.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia B ejecutado con exito

echo .
echo =======
echo ejecutando contingencia C: limpieza de datos
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P03R02_CCR_NCAPAS_C_ContingenciaDatos.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia C ejecutado con exito

echo .
echo =======
echo ejecutando contingencia D: eliminacion de las tablas
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P03R02_CCR_NCAPAS_D_ContingenciaTablas.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia D ejecutado con exito

echo .
echo =======
echo ejecutando contingencia E: eliminacion de la BD
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d master -i "%SCRIPTS_DIR%P03R02_CCR_NCAPAS_E_DropDatabase.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia E ejecutado con exito

echo .
echo =======
echo SE EJECUTARON TODAS LOS CONTINGENCIAS CORRECTAMENTE
echo =======
goto end

:error
echo.
echo =======
echo ERROR FALLO LA EJECUCION DE LAS CONTINGENCIAS
echo =======
endlocal
cmd /k

:end
endlocal
cmd /k