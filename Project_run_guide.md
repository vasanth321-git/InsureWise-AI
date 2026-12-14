# InsureWise AI - Project Run Guide

You can start the full stack either using the one-click script or by running each service in a separate terminal.

---

### Option A: One-Click Startup (Recommended for Windows)

Double-click `start-all.bat` in the project root folder, or run:
```cmd
.\start-all.bat
```
This automatically launches all three services in separate command prompt windows.

---

### Option B: Manual Startup (PowerShell / Command Prompt)

#### 1. ML Service (FastAPI - Port 8000)
In **PowerShell** (notice the `&` operator):
```powershell
cd "c:\Users\vasanthakumar.m\Downloads\InsureWise-AI\Ml_Service"
& "..\venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```
*If using standard Command Prompt (cmd.exe):*
```cmd
cd /d "c:\Users\vasanthakumar.m\Downloads\InsureWise-AI\Ml_Service"
..\venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```
* Interactive Swagger Docs: [http://localhost:8000/docs](http://localhost:8000/docs)
* Health Check: [http://localhost:8000/health](http://localhost:8000/health)

---

#### 2. Backend API (Express.js - Port 5000)
Open a second terminal:
```powershell
cd "c:\Users\vasanthakumar.m\Downloads\InsureWise-AI\backend"
npm start
```
* Health Endpoint: [http://localhost:5000/health](http://localhost:5000/health)

---

#### 3. Frontend (Vite + React - Port 5173)
Open a third terminal:
```powershell
cd "c:\Users\vasanthakumar.m\Downloads\InsureWise-AI\frontend"
npm run dev
```
* Web App URL: [http://localhost:5173](http://localhost:5173)
