# 🚀 Quick Start Guide

## Healthcare Task Management App

### What is this app?
A comprehensive web application for students to manage academic tasks, deadlines, and study schedules with features like:
- User registration and login
- Create and manage tasks
- Set priority levels and deadlines
- Track progress with statistics
- Responsive design for all devices

---

## Installation (2 Minutes)

### Option 1: Automatic Setup (Recommended for Windows)
1. Double-click `setup.bat` file
2. Wait for npm dependencies to install
3. Done!

### Option 2: Manual Setup

**Step 1: Install Backend**
```bash
cd server
npm install
```

**Step 2: Install Frontend**
```bash
cd client
npm install
```

---

## Running the App

### Start Backend Server (Terminal 1)
```bash
cd server
npm start
```
✅ Backend runs at: `http://localhost:5000`

### Start Frontend App (Terminal 2)
```bash
cd client
npm start
```
✅ Frontend opens at: `http://localhost:3000`

> **Tip:** Keep both terminals open while developing

---

## First Time Usage

1. **Create Account**
   - Click "Register here" on login page
   - Enter email, password, first name, last name
   - Click Register

2. **Login**
   - Use your registered email and password
   - You'll see the dashboard

3. **Create Your First Task**
   - Click "+ Create Task" button
   - Fill in task details:
     - Title (required)
     - Subject/Course
     - Description
     - Due Date
     - Priority (Low/Medium/High)
     - Reminder Time
   - Click "Create Task"

4. **Manage Tasks**
   - ✅ Check box to mark task complete
   - ✏️ Click Edit to modify task
   - 🗑️ Click Delete to remove task
   - 📊 View statistics at top

5. **Filter Tasks**
   - Use sidebar to filter: All Tasks, Pending, Completed

---

## Features Overview

| Feature | Description |
|---------|-------------|
| 🔐 Authentication | Secure login/registration |
| 📝 Task Creation | Add tasks with details |
| 🎯 Priority Levels | High, Medium, Low |
| 📅 Deadlines | Set due dates and reminders |
| 📊 Statistics | View task completion stats |
| 🔍 Filters | Filter by status or subject |
| 📱 Responsive | Works on desktop and mobile |

---

## Troubleshooting

### Issue: "Cannot connect to server"
**Solution:** 
- Make sure backend is running on Terminal 1
- Check that port 5000 is not in use

### Issue: App won't load in browser
**Solution:**
- Make sure frontend is running on Terminal 2
- Try hard refresh: Ctrl+Shift+R (Windows)
- Check browser console for errors

### Issue: Dependencies not installing
**Solution:**
```bash
# Clear npm cache
npm cache clean --force

# Delete node_modules folder
rm -rf node_modules

# Reinstall
npm install
```

### Issue: Port already in use
**Solution:** Edit `server/.env`
```
PORT=5001
```

---

## API Endpoints (For Reference)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/register` | Register user |
| POST | `/api/auth/login` | Login user |
| GET | `/api/tasks/` | Get all tasks |
| POST | `/api/tasks/` | Create task |
| PUT | `/api/tasks/:id` | Update task |
| DELETE | `/api/tasks/:id` | Delete task |
| GET | `/api/users/stats` | Get statistics |
| GET | `/api/users/profile` | Get profile |

---

## Project Structure

```
HealthcareApp/
├── server/              # Backend (Node.js + Express)
│   ├── routes/         # API endpoints
│   ├── models/         # Database
│   └── middleware/     # Auth middleware
├── client/             # Frontend (React)
│   ├── src/
│   │   ├── pages/     # Login, Register, Dashboard
│   │   ├── components/ # TaskForm, TaskList, Stats
│   │   └── styles/    # CSS files
│   └── public/        # Static files
└── README.md          # Full documentation
```

---

## Next Steps

1. ✅ Install dependencies
2. ✅ Start backend server
3. ✅ Start frontend app
4. ✅ Register and login
5. ✅ Create your first task
6. ✅ Manage and track tasks

---

## Need Help?

Check `README.md` for detailed documentation or review the code comments in `server/routes/` and `client/src/pages/`.

---

**Happy Task Managing! 📚✅**

Need support? Review database schema in README.md or server/models/database.js
