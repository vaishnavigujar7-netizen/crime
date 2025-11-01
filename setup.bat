@echo off
echo Setting up Crime Report Management System...

REM Backend setup
echo Setting up backend...
cd backend

REM Create virtual environment
python -m venv venv

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Install dependencies
pip install -r requirements.txt

REM Initialize database
python init_db.py

echo Backend setup complete!

REM Frontend setup
echo Setting up frontend...
cd ..\frontend

REM Install dependencies
npm install

echo Frontend setup complete!

echo.
echo Setup completed successfully!
echo.
echo To start the application:
echo 1. Backend: cd backend ^&^& venv\Scripts\activate ^&^& python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
echo 2. Frontend: cd frontend ^&^& npm run dev
echo.
echo Demo Login Credentials:
echo - Admin: admin@crimewatch.com / password123
echo - Police: officer@police.gov / password123
echo - User: citizen@email.com / password123
echo.
echo API Documentation: http://localhost:8000/docs
echo Frontend: http://localhost:3000

pause