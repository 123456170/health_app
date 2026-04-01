# Healthcare Task Management App

A comprehensive web application for students to manage academic tasks, deadlines, and study schedules efficiently.

## Features

✅ **User Authentication**
- Registration and Login with secure password hashing
- JWT authentication for protected routes

✅ **Task Management**
- Create, Read, Update, Delete tasks
- Set task priority (Low, Medium, High)
- Organize by subject/course
- Track task status (Pending, Completed)

✅ **Dashboard**
- Real-time statistics
- View all tasks, pending tasks, or completed tasks
- Filter and search functionality

✅ **Reminders & Scheduling**
- Set due dates and reminder times
- Calendar integration for viewing tasks by date

✅ **User Profile**
- User account management
- Profile information updates

✅ **Responsive Design**
- Mobile-friendly interface
- Clean and intuitive UI

## Tech Stack

**Backend:**
- Node.js with Express.js
- SQLite3 database
- JWT authentication
- bcryptjs for password hashing

**Frontend:**
- React 18
- React Router v6
- Axios for API calls
- CSS3 for styling

## Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- npm (Node Package Manager)

### Step 1: Clone/Extract the Project
```bash
cd c:\Users\Ibrar\Desktop\HealthcareApp
```

### Step 2: Setup Backend Server

1. Navigate to server directory:
```bash
cd server
```

2. Install dependencies:
```bash
npm install
```

3. Start the backend server:
```bash
npm start
```

The server will run on `http://localhost:5000`

**Note:** The database (healthcare_app.db) will be created automatically on first run.

### Step 3: Setup Frontend Client

1. In a new terminal, navigate to client directory:
```bash
cd client
```

2. Install dependencies:
```bash
npm install
```

3. Start the React development server:
```bash
npm start
```

The application will open at `http://localhost:3000`

### Frontend API Base URL Configuration

The frontend now uses a centralized API base URL in `client/src/config/api.js`.

Default:
- `http://localhost:5000`

To override it, create `client/.env` and set:
```
REACT_APP_API_BASE_URL=http://localhost:5000
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user

### Tasks
- `GET /api/tasks/` - Get all tasks (with optional filters: status, subject, priority)
- `GET /api/tasks/:id` - Get single task
- `POST /api/tasks/` - Create new task
- `PUT /api/tasks/:id` - Update task
- `DELETE /api/tasks/:id` - Delete task
- `GET /api/tasks/calendar/range` - Get tasks by date range

### Users
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile
- `GET /api/users/stats` - Get dashboard statistics

## Usage

1. **Register**: Create a new account with email and password
2. **Login**: Sign in with your credentials
3. **Dashboard**: View your tasks and statistics
4. **Create Task**: Click "Create Task" button to add new tasks
5. **Manage Tasks**: 
   - Mark tasks as complete by checking the checkbox
   - Edit task details by clicking "Edit"
   - Delete tasks by clicking "Delete"
6. **Filter Tasks**: Use sidebar menu to filter by status
7. **Logout**: Click "Logout" to exit

## Project Structure

```
HealthcareApp/
├── server/                 # Backend server
│   ├── routes/            # API routes
│   │   ├── auth.js
│   │   ├── tasks.js
│   │   └── users.js
│   ├── models/            # Database models
│   │   └── database.js
│   ├── middleware/        # Express middleware
│   │   └── auth.js
│   ├── server.js          # Main server file
│   ├── package.json
│   └── .env               # Environment variables
│
└── client/                # Frontend React app
    ├── src/
    │   ├── pages/        # Page components
    │   │   ├── Login.js
    │   │   ├── Register.js
    │   │   └── Dashboard.js
    │   ├── components/   # Reusable components
    │   │   ├── TaskForm.js
    │   │   ├── TaskList.js
    │   │   └── Statistics.js
    │   ├── styles/       # CSS files
    │   │   ├── Auth.css
    │   │   ├── Dashboard.css
    │   │   ├── TaskForm.css
    │   │   ├── TaskList.css
    │   │   └── Statistics.css
    │   ├── App.js
    │   ├── index.js
    │   └── index.css
    ├── public/
    │   └── index.html
    └── package.json
```

## Database Schema

### Users Table
```sql
id (INTEGER, PRIMARY KEY)
email (TEXT, UNIQUE)
password (TEXT)
firstName (TEXT)
lastName (TEXT)
role (TEXT, DEFAULT: 'student')
createdAt (DATETIME)
updatedAt (DATETIME)
```

### Tasks Table
```sql
id (INTEGER, PRIMARY KEY)
userId (INTEGER, FOREIGN KEY)
title (TEXT)
description (TEXT)
subject (TEXT)
dueDate (DATETIME)
priority (TEXT)
status (TEXT, DEFAULT: 'pending')
reminderTime (DATETIME)
createdAt (DATETIME)
updatedAt (DATETIME)
```

### Reminders Table
```sql
id (INTEGER, PRIMARY KEY)
taskId (INTEGER, FOREIGN KEY)
reminderTime (DATETIME)
notificationSent (BOOLEAN)
createdAt (DATETIME)
```

## Future Enhancements

- Email notifications for reminders
- Collaborative task sharing
- Task analytics and insights
- Mobile app versions
- Calendar view integration
- File attachments for tasks
- Task comments and notes
- Admin dashboard for managing users
- Task templates
- Recurring tasks

## Troubleshooting

### Port Already in Use
If port 5000 is already in use, modify `.env`:
```
PORT=5001
```

### Database Issues
Delete `healthcare_app.db` in the server folder to reset the database.

### CORS Errors
Ensure the backend server is running and the URL matches `http://localhost:5000` in the frontend.

## License

This project is open source and available under the MIT License.

## Support

For issues or questions, please create an issue in the project repository.

---

**Happy Task Managing! 📚✅**
