@echo off
set /p "archivo=Arrastra el archivo aqui para calcular su SHA256: "
certutil -hashfile %archivo% SHA256
pause
