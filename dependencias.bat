@echo off
chcp 65001 > nul
title Instalador de Dependencias - Sistema Sabirus Warmi
color 0A

echo ╔════════════════════════════════════════════════════════════╗
echo ║     INSTALADOR DE DEPENDENCIAS - SABIRUS WARMI             ║
echo ║     Sistema de Gestión con IA y Reportes PDF              ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

:: Verificar si Python está instalado
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: Python no está instalado
    echo.
    echo Por favor, instala Python desde: https://www.python.org/downloads/
    echo Asegúrate de marcar "Add Python to PATH" durante la instalación
    pause
    exit /b 1
)

echo ✅ Python detectado
python --version
echo.

:: Verificar si pip está instalado
pip --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: pip no está instalado
    echo Instalando pip...
    python -m ensurepip --upgrade
    if errorlevel 1 (
        echo ❌ No se pudo instalar pip
        pause
        exit /b 1
    )
)

echo ✅ pip detectado
pip --version
echo.

echo ════════════════════════════════════════════════════════════
echo  ACTUALIZANDO PIP
echo ════════════════════════════════════════════════════════════
python -m pip install --upgrade pip
echo.

echo ════════════════════════════════════════════════════════════
echo  INSTALANDO DEPENDENCIAS PRINCIPALES
echo ════════════════════════════════════════════════════════════
echo.

echo [1/8] Instalando Flask...
pip install Flask
echo.

echo [2/8] Instalando Flask-SQLAlchemy...
pip install Flask-SQLAlchemy
echo.

echo [3/8] Instalando Werkzeug...
pip install Werkzeug
echo.

echo [4/8] Instalando FPDF2 (Generación de PDF)...
pip install fpdf2
echo.

echo [5/8] Instalando llama-cpp-python (Modelo de IA)...
echo NOTA: Esta instalación puede tardar varios minutos...
pip install llama-cpp-python
echo.

echo [6/8] Instalando SQLAlchemy...
pip install SQLAlchemy
echo.

echo [7/8] Instalando dependencias adicionales...
pip install python-dateutil
echo.

echo [8/8] Verificando todas las instalaciones...
pip install --upgrade Flask Flask-SQLAlchemy Werkzeug fpdf2 llama-cpp-python
echo.

echo ════════════════════════════════════════════════════════════
echo  VERIFICANDO INSTALACIÓN
echo ════════════════════════════════════════════════════════════
echo.

python -c "import flask; print('✅ Flask:', flask.__version__)" 2>nul || echo ❌ Flask NO instalado
python -c "import flask_sqlalchemy; print('✅ Flask-SQLAlchemy instalado')" 2>nul || echo ❌ Flask-SQLAlchemy NO instalado
python -c "import werkzeug; print('✅ Werkzeug:', werkzeug.__version__)" 2>nul || echo ❌ Werkzeug NO instalado
python -c "from fpdf import FPDF; print('✅ FPDF2 instalado')" 2>nul || echo ❌ FPDF2 NO instalado
python -c "from llama_cpp import Llama; print('✅ llama-cpp-python instalado')" 2>nul || echo ❌ llama-cpp-python NO instalado
echo.

echo ════════════════════════════════════════════════════════════
echo  CREANDO ESTRUCTURA DE CARPETAS
echo ════════════════════════════════════════════════════════════
echo.

if not exist "templates" mkdir templates && echo ✅ Carpeta templates creada
if not exist "static" mkdir static && echo ✅ Carpeta static creada
if not exist "static\uploads" mkdir static\uploads && echo ✅ Carpeta static\uploads creada
if not exist "modelo" mkdir modelo && echo ✅ Carpeta modelo creada
echo.

echo ════════════════════════════════════════════════════════════
echo  INSTALACIÓN COMPLETADA
echo ════════════════════════════════════════════════════════════
echo.
echo ✅ Todas las dependencias han sido instaladas
echo.
echo 📋 PARA EJECUTAR EL SISTEMA:
echo    1. Asegúrate de tener el modelo .gguf en la carpeta "modelo"
echo    2. Ejecuta: python app.py
echo    3. Accede a: http://localhost:5000
echo    4. Usuario: admin
echo    5. Contraseña: admin123
echo.

pause