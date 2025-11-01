# Installation and Setup Instructions

## Prerequisites
- Python 3.8 or higher
- Node.js 18 or higher
- npm or yarn

## Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Create virtual environment:
```bash
python -m venv venv
```

3. Activate virtual environment:
- Windows: `venv\Scripts\activate`
- Linux/Mac: `source venv/bin/activate`

4. Install dependencies:
```bash
pip install -r requirements.txt
```

5. Initialize database:
```bash
python init_db.py
```

6. Start backend server:
```bash
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

## Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start development server:
```bash
npm run dev
```

## Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Documentation: http://localhost:8000/docs

## Demo Login Credentials

After running `init_db.py`, use these credentials:

- **Admin**: admin@crimewatch.com / password123
- **Police**: officer@police.gov / password123
- **User**: citizen@email.com / password123

## Troubleshooting

### Bcrypt Error Fix
If you encounter bcrypt version errors:

1. Uninstall existing bcrypt:
```bash
pip uninstall bcrypt
```

2. Install compatible version:
```bash
pip install bcrypt==3.2.2
```

3. Reinstall passlib:
```bash
pip install --force-reinstall passlib[bcrypt]==1.7.4
```

### Database Issues
If database issues occur:

1. Delete existing database:
```bash
rm crime_reports.db
```

2. Reinitialize:
```bash
python init_db.py
```

### Port Conflicts
If ports are in use:

- Backend: Change port in uvicorn command: `--port 8001`
- Frontend: Change port in package.json or use `npm run dev -- -p 3001`

## Environment Variables

Create `.env` file in backend directory:
```
SECRET_KEY=your-super-secret-key-change-this-in-production
DATABASE_URL=sqlite:///./crime_reports.db
CORS_ORIGINS=http://localhost:3000
DEBUG=True
```

Create `.env.local` file in frontend directory:
```
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_APP_NAME=Crime Report Management System
```