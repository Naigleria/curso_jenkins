#!/bin/bash

echo "Activando el entorno virtual..."
if [ ! -d "venv" ]; then
    echo "El entorno virtual no existe. Creando uno nuevo..."
    python3 -m venv venv
fi
source venv/bin/activate

echo "Instalando dependencias..."
pip install --upgrade pip   
pip install -r requirements.txt

echo "Ejecutando pruebas con pytest..."
pytest tests/ --junitxml=reports/test-results.xml --html=reports/test-results.html --self-contained-html

echo "Pruebas finalizadas. Los resultados se han guardado en la carpeta 'reports'. "