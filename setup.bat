
@echo off
title Setup PySpark Flight ETL

echo ==================================================
echo SETUP ENVIRONMENT PYSPARK FLIGHT ETL
echo ==================================================

echo.
echo [1/5] Membuat virtual environment...
py -3.12 -m venv .venv

if errorlevel 1 (
    echo ERROR: Python 3.12 belum tersedia.
    pause
    exit /b 1
)

echo.
echo [2/5] Mengaktifkan virtual environment...
call .venv\Scripts\activate.bat

echo.
echo [3/5] Memperbarui pip...
python -m pip install --upgrade pip

echo.
echo [4/5] Menginstal seluruh library...
python -m pip install -r requirements.txt

if errorlevel 1 (
    echo ERROR: Instalasi library gagal.
    pause
    exit /b 1
)

echo.
echo [5/5] Mendaftarkan Jupyter Kernel...
python -m ipykernel install --user --name pyspark-flight-etl --display-name "Python (.venv) - PySpark Flight ETL"

echo.
echo ==================================================
echo SETUP ENVIRONMENT SELESAI
echo ==================================================
echo.
echo Interpreter : .venv\Scripts\python.exe
echo Kernel      : Python (.venv) - PySpark Flight ETL
echo.
pause
