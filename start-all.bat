@echo off
title InsureWise AI Runner
echo ======================================================
echo           Starting InsureWise AI Services
echo ======================================================

echo [1/3] Launching ML Service (FastAPI on Port 8000)...
start "InsureWise - ML Service (Port 8000)" cmd /k "cd /d "%~dp0Ml_Service" && "..\venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"

timeout /t 2 >nul

echo [2/3] Launching Backend API (Express on Port 5000)...
start "InsureWise - Backend (Port 5000)" cmd /k "cd /d "%~dp0backend" && npm start"

timeout /t 2 >nul

echo [3/3] Launching Frontend (Vite React on Port 5173)...
start "InsureWise - Frontend (Port 5173)" cmd /k "cd /d "%~dp0frontend" && npm run dev"

echo.
echo ======================================================
echo All 3 services have been launched in separate windows!
echo - Frontend:   http://localhost:5173
echo - Backend:    http://localhost:5000
echo - ML Swagger: http://localhost:8000/docs
echo ======================================================
pause

