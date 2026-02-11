# Quick Start Guide

## 🚀 Getting Started with Student Management System

Follow these steps to get your Student Management System up and running!

## Prerequisites

- **Python 3.7+** installed on your system
- A modern web browser (Chrome, Firefox, Safari, Edge)

## ⚙️ Installation

### Step 1: Install Backend Dependencies

1. Open a terminal/command prompt
2. Navigate to the backend folder:
   ```bash
   cd backend
   ```

3. Create a virtual environment (recommended):
   ```bash
   # Windows
   python -m venv venv
   venv\Scripts\activate
   
   # macOS/Linux
   python3 -m venv venv
   source venv/bin/activate
   ```

4. Install required packages:
   ```bash
   pip install -r requirements.txt
   ```

### Step 2: Run the Backend Server

1. While in the backend folder with virtual environment activated:
   ```bash
   python app.py
   ```

2. You should see output like:
   ```
   * Running on http://127.0.0.1:5000
   * Debug mode: on
   ```

3. **Keep this terminal open** - your backend server is now running!

### Step 3: Open the Frontend

1. Open a new terminal/command prompt
2. Navigate to the frontend folder:
   ```bash
   cd frontend
   ```

3. **Option A: Simple (Direct Open)**
   - Double-click `index.html` in the frontend folder
   - The application will open in your default browser

4. **Option B: Recommended (Using Python Server)**
   ```bash
   # Python 3
   python -m http.server 8000
   
   # Or Python 2
   python -m SimpleHTTPServer 8000
   ```
   - Open your browser and go to: `http://localhost:8000`

## 🎯 Using the Application

### Dashboard
- Shows total students, active/inactive count, and average CGPA
- Visual chart showing distribution of students by major

### All Students
- View all student records in a paginated table
- Click **Search** to find students by name, email, or roll number
- Click **Edit** to modify student information
- Click **Delete** to remove a student

### Add Student
- Fill in the student form with required information:
  - Roll Number (required, must be unique)
  - First Name (required)
  - Last Name (required)
  - Email (required, must be unique)
  - Other optional fields: Phone, DOB, Gender, Major, CGPA, etc.
- Click **Add Student** to save

## 📊 Sample Data

To test the application, add some sample students:

1. **Roll Number**: STU001, **Name**: John Doe, **Email**: john@example.com
2. **Roll Number**: STU002, **Name**: Jane Smith, **Email**: jane@example.com
3. **Roll Number**: STU003, **Name**: Bob Wilson, **Email**: bob@example.com

## 🔧 Configuration

### Change Backend Port
If port 5000 is already in use, edit `backend/app.py`:
```python
if __name__ == '__main__':
    init_db()
    app.run(debug=True, host='0.0.0.0', port=5001)  # Change port here
```

### Change Frontend API URL
If backend is running on a different host/port, edit `frontend/script.js`:
```javascript
const API_BASE_URL = 'http://localhost:5001/api';  // Update URL here
```

## 🆘 Troubleshooting

### Backend won't start
- Check Python is installed: `python --version`
- Ensure port 5000 is free: `netstat -ano | findstr :5000` (Windows)
- Check dependencies: `pip install -r requirements.txt`

### Frontend won't load data
- Ensure backend is running (check terminal for Flask server message)
- Check browser console for CORS errors (F12 → Console tab)
- Verify API URL in `script.js` matches backend address

### Database errors
- Delete `backend/students.db` and restart the backend
- The database will be recreated automatically

### Port 5000 is in use
- Change the port in `app.py`
- Update the API_BASE_URL in `frontend/script.js`

## 📝 API Endpoints Reference

```
GET  /api/students                    # Get all students
GET  /api/students/<id>               # Get specific student
POST /api/students                    # Create new student
PUT  /api/students/<id>               # Update student
DELETE /api/students/<id>             # Delete student
GET  /api/statistics                  # Get dashboard stats
```

## 📚 File Structure

```
studentmanagementsystem/
├── backend/
│   ├── app.py                    # Flask application
│   ├── requirements.txt           # Python dependencies
│   ├── .env.example              # Environment variables example
│   └── students.db               # Database (auto-created)
│
├── frontend/
│   ├── index.html                # Main HTML
│   ├── styles.css                # Styling
│   └── script.js                 # JavaScript logic
│
├── README.md                     # Full documentation
├── QUICKSTART.md                 # This file
├── run_backend.bat               # Windows startup script
├── run_backend.sh                # Linux/Mac startup script
└── .gitignore                    # Git ignore rules
```

## 🎉 You're Ready!

Your Student Management System is all set up. Start adding students and managing data!

### Next Steps:
1. ✅ Start the backend server
2. ✅ Open the frontend in your browser
3. ✅ Add some students to test
4. ✅ Try editing and deleting records
5. ✅ Check the dashboard for statistics

---

**Need help?** Check the README.md file for detailed documentation!
