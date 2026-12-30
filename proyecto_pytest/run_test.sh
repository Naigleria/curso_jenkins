#!/bin/bash

echo "Iniciando ejecución de pruebas en jenkins..."

#Verificar si el entorno virtual existe, si no, crearlo
if [ ! -d "venv" ]; then
    echo "El entorno virtual no existe. Creando uno nuevo..."
    python3 -m venv venv
fi

# Activar el entorno virtual correctamente
if [ -f "venv/bin/activate" ]; then
    source venv/bin/activate
elif [ -f "venv/Scripts/activate" ]; then #Para Windows
    source venv/Scripts/activate
else
    echo "No se pudo activar el entorno virtual. Asegúrate de que 'venv' esté configurado correctamente."
    exit 1
fi

# Verificar si pip está instalado correctamente
echo "Instalando dependencias..."
pip install --upgrade pip --break-system-packages
pip install -r requirements.txt --break-system-packages

mkdir -p reports

# Ejecutar las pruebas con pytest y generar reportes en formato XML y HTML
echo "Ejecutando pruebas con pytest..."
venv/bin/python -m pytest tests/ --junitxml=reports/test-results.xml --html=reports/test-results.html --self-contained-html

echo "Pruebas finalizadas. Los resultados se han guardado en la carpeta 'reports'. "