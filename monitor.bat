@echo off
title System Monitor Utility
color 0A

echo ==============================================
echo        СИСТЕМНЫЙ МОНИТОР - ОТЧЕТ
echo ==============================================
echo.

echo [1] ДАТА И ВРЕМЯ
echo Дата: %date%
echo Время: %time%
echo.

echo [2] ИМЯ КОМПЬЮТЕРА И ПОЛЬЗОВАТЕЛЯ
echo Компьютер: %computername%
echo Пользователь: %username%
echo.

echo [3] ЗАГРУЗКА ПРОЦЕССОРА
wmic cpu get loadpercentage 2>nul
echo.

echo [4] ОПЕРАТИВНАЯ ПАМЯТЬ
systeminfo | findstr /C:"Total Physical Memory" /C:"Available Physical Memory"
echo.

echo [5] СВОБОДНОЕ МЕСТО НА ДИСКАХ
wmic logicaldisk where drivetype=3 get deviceid, freespace, size 2>nul
echo.

echo [6] IP-АДРЕС
ipconfig | findstr /C:"IPv4"
echo.

echo ==============================================
echo   ОТЧЕТ ГОТОВ22:53 12.06.202622:53 12.06.2026
echo ==============================================
pause