@echo off
title FitStudIA
if not exist venv (
    echo Configurando entorno por primera vez...
    py -m venv venv 2>nul || python -m venv venv
)
venv\Scripts\python.exe -m pip install -q -r requirements.txt
venv\Scripts\python.exe main.py
pause