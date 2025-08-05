@echo off


echo Iniciando entorno virtual...
call venv\Scripts\activate.bat

echo Aplicando migraciones...
python manage.py migrate

echo Ejecutando servidor...
start http://127.0.0.1:8000
python manage.py runserver

pause
