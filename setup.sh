#!/bin/bash

echo "Setting up Crime Report Management System..."

# Backend setup
echo "Setting up backend..."
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment (Windows)
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    source venv/Scripts/activate
else
    source venv/bin/activate
fi

# Install dependencies
pip install -r requirements.txt

# Initialize database
python init_db.py

echo "Backend setup complete!"

# Frontend setup
echo "Setting up frontend..."
cd ../frontend

# Install dependencies
npm install

echo "Frontend setup complete!"

echo ""
echo "Setup completed successfully!"
echo ""
echo "To start the application:"
echo "1. Backend: cd backend && venv\\Scripts\\activate && python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000"
echo "2. Frontend: cd frontend && npm run dev"
echo ""
echo "Demo Login Credentials:"
echo "- Admin: admin@crimewatch.com / password123"
echo "- Police: officer@police.gov / password123"  
echo "- User: citizen@email.com / password123"
echo ""
echo "API Documentation: http://localhost:8000/docs"
echo "Frontend: http://localhost:3000"