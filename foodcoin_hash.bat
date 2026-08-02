@echo off
if [%]== goto usage
set STRING="%*"
set TMPFILE="%TMP%\hash-%RANDOM%.tmp"
echo | set /p=%STRING% > %TMPFILE%
echo Calculando hash para FoodCoin...
certutil -hashfile %TMPFILE% SHA256 | findstr /v "hash"
del %TMPFILE%
goto :eof
:usage
echo Uso: %0 [Escribe aqui los datos de la transaccion]
pause
