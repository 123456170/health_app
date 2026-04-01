# Test Credentials & Example Data

## Demo Account
After you run the app for the first time, you can create an account. Here's an example:

**Sample Registration:**
- First Name: John
- Last Name: Doe
- Email: john@example.com
- Password: password123

Then login with these credentials.

---

## Example Tasks to Create

Once logged in, try creating these tasks:

### Task 1: Programming Assignment
- Title: Complete Python Assignment
- Subject: Computer Science 101
- Description: Finish the fibonacci function implementation
- Priority: High
- Due Date: 2024-04-15 at 23:59

### Task 2: Study Session
- Title: Prepare for Math Midterm
- Subject: Calculus II
- Description: Review chapters 5-8, solve practice problems
- Priority: High
- Due Date: 2024-04-20 at 09:00

### Task 3: Project Work
- Title: Group Project Presentation
- Subject: History
- Description: Create slides and practice presentation
- Priority: Medium
- Due Date: 2024-04-25 at 14:00

### Task 4: Reading Assignment
- Title: Read Chemistry Textbook Chapter 12
- Subject: Chemistry 201
- Description: Complete reading and answer review questions
- Priority: Low
- Due Date: 2024-04-30 at 17:00

---

## Database Reset

If you want to start fresh:

1. Stop the backend server (Ctrl+C)
2. Delete the `healthcare_app.db` file in the `server` folder
3. Restart the backend server
4. A new database will be created automatically

---

## Test the Features

After creating tasks, test these features:

1. **Filter Tasks**: Click buttons in sidebar to filter by status
2. **Mark Complete**: Check the checkbox for a task
3. **Edit Task**: Click Edit and change task details
4. **Delete Task**: Click Delete to remove a task
5. **View Statistics**: See total, completed, pending, and high-priority tasks
6. **Logout**: Click Logout in top-right corner

---

## API Testing (Optional)

You can test the backend API using tools like Postman or curl:

### Register User
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "test123",
    "firstName": "Test",
    "lastName": "User"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "test123"
  }'
```

Response will include a token - copy it for authenticated requests.

### Get Tasks (Replace TOKEN)
```bash
curl -X GET http://localhost:5000/api/tasks/ \
  -H "Authorization: Bearer TOKEN"
```

---

## Common Test Scenarios

### Scenario 1: New User Journey
1. Register account
2. Create 3-5 tasks
3. Mark some as complete
4. View statistics
5. Filter by status
6. Logout and login again

### Scenario 2: Task Management
1. Create task with all details
2. Edit task (change priority or due date)
3. Mark as complete
4. Create another task
5. Delete one task

### Scenario 3: Dashboard Overview
1. Create tasks for different subjects
2. Create high, medium, and low priority tasks
3. Track completion percentage
4. View all statistics

---

## Notes

- All data is stored locally in SQLite database
- No internet connection needed after setup
- No API keys required
- For demo purposes, use simple passwords
- All timestamps are stored in ISO format

---

Enjoy testing the Healthcare Task Management App!
