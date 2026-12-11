@echo off
chcp 65001 >nul
title Mi Mercado - quitar la revision de las 22:00
echo.
echo  Quitando la revision automatica de precios de las 22:00...
echo.
schtasks /Query /TN "Mi Mercado - revisar precios" >nul 2>nul
if errorlevel 1 (
  echo  No habia ninguna revision automatica programada en este ordenador.
) else (
  schtasks /Delete /TN "Mi Mercado - revisar precios" /F >nul
  if errorlevel 1 (
    echo  No se pudo quitar. Abre "Programador de tareas", busca
    echo  "Mi Mercado - revisar precios" y eliminala a mano.
  ) else (
    echo  Listo: este ordenador ya no revisara los precios solo.
  )
)
if exist "%LOCALAPPDATA%\MiMercado\ejecutar_oculto.vbs" del "%LOCALAPPDATA%\MiMercado\ejecutar_oculto.vbs"
if exist "%LOCALAPPDATA%\MiMercado\tarea.ps1" del "%LOCALAPPDATA%\MiMercado\tarea.ps1"
echo.
echo  Los precios se actualizan ahora solo cuando tu quieras, con el boton
echo  "Actualizar precios" de la web.
echo.
pause
