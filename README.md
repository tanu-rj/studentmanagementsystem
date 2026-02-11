# Student Management System

A full-stack web application for managing student information efficiently. Built with Python Flask backend and modern HTML/CSS/JavaScript frontend.

## Features

✨ **Student Management**
- Add, view, edit, and delete student records
- Search students by roll number, name, or email
- Pagination for easy navigation through large datasets

📊 **Dashboard**
- View total number of students
- Track active and inactive students
- Monitor average CGPA
- Visual chart showing students by major
- Real-time statistics updates

📋 **Student Information**
- Comprehensive student profiles including:
  - Basic information (name, email, phone)
  - Academic details (roll number, major, CGPA)
  - Personal details (date of birth, gender, address)
  - Status tracking (active/inactive)

🔍 **Advanced Search**
- Search across multiple fields
- Instant results with pagination

## Project Structure

```
studentmanagementsystem/
├── backend/
│   ├── app.py                 # Flask application with all routes
│   ├── students.db            # SQLite database (auto-created)
│   └── requirements.txt        # Python dependencies
│
└── frontend/
    ├── index.html             # Main HTML file
    ├── styles.css             # CSS styling
    └── script.js              # JavaScript logic
```

## Backend

The backend is built with **Flask** and uses **SQLAlchemy** for database management.

### Technology Stack
- **Framework**: Flask 2.3.3
- **Database**: SQLite
- **ORM**: SQLAlchemy
- **CORS**: Flask-CORS for cross-origin requests

### Installation & Setup

1. **Navigate to backend directory**:
   ```bash
   cd backend
   ```

2. **Create a virtual environment** (optional but recommended):
   ```bash
   python -m venv venv
   # Activate it:
   # Windows: venv\Scripts\activate
   # Unix/macOS: source venv/bin/activate
   ```

3. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

4. **Run the Flask application**:
   ```bash
   python app.py
   ```

   The server will start at `http://localhost:5000`

### API Endpoints

#### Students
- **GET** `/api/students` - Get all students (with pagination and search)
  - Query params: `page`, `per_page`, `search`
  - Response: List of students with pagination info

- **GET** `/api/students/<id>` - Get a specific student
  - Response: Single student object

- **POST** `/api/students` - Create a new student
  - Body: Student object with required fields
  - Response: Created student with ID

- **PUT** `/api/students/<id>` - Update a student
  - Body: Student object with fields to update
  - Response: Updated student

- **DELETE** `/api/students/<id>` - Delete a student
  - Response: Success message

#### Statistics
- **GET** `/api/statistics` - Get dashboard statistics
  - Response: Total, active, inactive students; average CGPA; students by major

## Frontend

A responsive, modern web interface built with vanilla HTML, CSS, and JavaScript.

### Features
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Real-time Updates**: Instant feedback with toast notifications
- **Modern UI**: Gradient backgrounds, smooth animations, intuitive layout
- **Modal Windows**: Edit students in a modal dialog

### File Structure
- `index.html` - HTML structure with navigation, sections, and modal
- `styles.css` - Complete styling with responsive design
- `script.js` - JavaScript for API calls, form handling, and UI interactions

### How to Run

1. **Navigate to frontend directory**:
   ```bash
   cd frontend
   ```

2. **Open in a browser**:
   - Double-click `index.html` to open locally
   - OR use a local server (recommended):
     ```bash
     # Python 3
     python -m http.server 8000
     ```
     Then visit `http://localhost:8000`

## Usage Guide

### 1. **Dashboard**
   - View overall statistics
   - See students categorized by major
   - Monitor CGPA averages

### 2. **All Students**
   - Browse all student records
   - Search for specific students
   - Navigate with pagination
   - Edit or delete students from the table

### 3. **Add Student**
   - Fill in the student form
   - Required fields: Roll Number, First Name, Last Name, Email
   - Optional fields: Phone, DOB, Gender, Address, Major, CGPA
   - Submit to add the student

### 4. **Edit Student**
   - Click the "Edit" button on any student row
   - Modify the details in the modal
   - Click "Update Student" to save changes

### 5. **Delete Student**
   - Click the "Delete" button to remove a student
   - Confirm the deletion action

## Database Schema

### Students Table
```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    roll_number VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(10),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    major VARCHAR(100),
    cgpa FLOAT,
    enrollment_date DATETIME DEFAULT NOW,
    is_active BOOLEAN DEFAULT TRUE
);
```

## Configuration

### Backend Configuration
Modify the backend configuration by editing `app.py`:
- **Database**: Change `SQLALCHEMY_DATABASE_URI` to use a different database
- **Port**: Modify the port in `app.run(port=5000)`
- **Debug Mode**: Toggle `debug=True/False`

### Frontend Configuration
Update the API URL in `script.js`:
```javascript
const API_BASE_URL = 'http://localhost:5000/api';
```

## Troubleshooting

### Backend Issues
1. **Port already in use**: Change the port in `app.py` (e.g., `port=5001`)
2. **Database errors**: Delete `students.db` and restart the app
3. **Module not found**: Ensure all packages are installed (`pip install -r requirements.txt`)

### Frontend Issues
1. **API not connecting**: Ensure backend is running on `http://localhost:5000`
2. **CORS errors**: Check that Flask-CORS is installed on the backend
3. **Frontend not loading**: Use a local server instead of opening HTML directly

## Future Enhancements

- User authentication and role-based access
- Advanced filtering and sorting options
- Export data to CSV/Excel
- Student performance tracking
- Email notifications
- File upload for student photos
- RESTful API documentation with Swagger
- Backend unit tests
- Docker containerization

## License

This project is open source and available under the MIT License.

## Author

Created as a complete student management solution.

---

**Happy managing! 📚**
