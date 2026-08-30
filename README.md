# Club Management System

## Project Description

The Club Management System is a PHP-based web application designed for managing college or campus clubs. It helps administrators, club members, and students interact in a single platform for club-related activities such as sign-ups, approvals, events, notifications, and communication.

This project is built using plain PHP, MySQL, and frontend HTML/CSS. It is structured as a lightweight campus management portal and is suitable for academic projects, demo applications, and learning database-driven web development.

The app is designed around role-based access:

- Students can join clubs and view events.
- Club members can manage requests and submit events.
- Admins can review and approve club activities.

---

## Why This Project Exists

Many college club systems need a way to:

- track club membership
- review event requests
- communicate with members
- manage notifications
- provide a portal for student participation

This project serves that purpose by bringing all of those functionalities into one web-based platform.

---

## Features

### Student Features

- Student registration
- Student login
- Club enrollment
- View approved club events
- Receive notifications
- Access student dashboard

### Club Member Features

- Club member registration
- Club member login
- Submit club event requests
- View event status
- Manage club-related activities
- Participate in club communication

### Admin Features

- Admin authentication
- View approval requests
- Approve or reject events
- Monitor notifications
- Manage club operations and data
- Access analytic/dashboard screens

### Shared Modules

- Homepage portal for different user roles
- Club chat functionality
- Event feed and resource listing
- Password reset request flow
- Role-based dashboard pages

---

## Technology Stack

- PHP for backend logic
- MySQL for database storage
- HTML for web pages
- CSS for styling and layout
- JavaScript for front-end interactions
- Apache / XAMPP / WAMP for local hosting

---

## System Architecture

The application follows a simple three-layer structure:

1. Frontend layer
   - HTML and CSS pages under `frontend/`
   - User-facing pages such as login, signup, dashboard, and chat screens

2. Backend layer
   - PHP files under `backend/`
   - Handles login, registration, event submission, notifications, and database queries

3. Database layer
   - MySQL database imported from `DATABASE/club_management.sql`
   - Stores users, club records, chats, events, approvals, and notifications

This is a classic server-side application model where each page or form triggers a PHP script that connects to the database and processes the request.

---

## Project Folder Structure

```text
club_management_system/
├── backend/
│   ├── access_control.php
│   ├── add_event_media.php
│   ├── admin_approval.php
│   ├── approve_event.php
│   ├── chat_fetch.php
│   ├── chat_send.php
│   ├── clear_notifications.php
│   ├── club_event_request.php
│   ├── club_signup.php
│   ├── config.php
│   ├── enroll_club.php
│   ├── event_feed.php
│   ├── export_events.php
│   ├── export_members.php
│   ├── fetch_club_events.php
│   ├── fetch_club_students.php
│   ├── fetch_notifications.php
│   ├── graph_data.php
│   ├── login.php
│   ├── logout.php
│   ├── pending_count.php
│   ├── pending_events.php
│   ├── resource_requests.php
│   ├── send_notification.php
│   ├── send_reset_link.php
│   ├── student_events.php
│   ├── student_signup.php
│   ├── update_resource_status.php
│   └── uploads/
├── DATABASE/
│   └── club_management.sql
├── frontend/
│   ├── admin_dashboard.html
│   ├── admin_graphs.html
│   ├── admin_login.html
│   ├── all_clubs.html
│   ├── club_chat.html
│   ├── club_event_request.html
│   ├── club_login.html
│   ├── club_manage_events.html
│   ├── club_member_dashboard.html
│   ├── club_member_dashboard.php
│   ├── club_signup.html
│   ├── club_view_students.html
│   ├── dance_club_chat.html
│   ├── enroll_club.html
│   ├── enroll.html
│   ├── forgot_password.html
│   ├── index.html
│   ├── literary_club_chat.html
│   ├── my_event_status.php
│   ├── notifications.php
│   ├── photography_club_chat.html
│   ├── request_reset.html
│   ├── resource_approved_events.php
│   ├── send_notification.html
│   ├── student_dashboard.html
│   ├── student_events.html
│   ├── student_login.html
│   ├── student_signup.html
│   ├── style.css
│   ├── clubs/
│   └── club_chats/
├── uploads/
│   └── images/
├── README.md
└── .gitignore
```

---

## Prerequisites

To run this application locally, install the following:

- PHP 8.0+ recommended
- MySQL 8.0 or MariaDB
- Apache or XAMPP / WAMP / LAMP stack
- A modern browser

You should also ensure that both PHP and MySQL are available in your system PATH so they can be used from the terminal.

---

## Database Configuration

The backend configuration is located in:

- `backend/config.php`

The current connection settings are:

```php
<?php
$servername = "localhost";
$username = "root";
$password = "PRANEETH@18";
$dbname = "club_management";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
```

If your local MySQL has a different root password, change it here before starting the app.

---

## Database Setup

Follow these steps to import the database.

### Step 1: Start MySQL

Make sure MySQL is running before import.

### Step 2: Create the database

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS club_management;"
```

### Step 3: Import the SQL dump

```bash
mysql -u root -p club_management < DATABASE/club_management.sql
```

### PowerShell version

```powershell
mysql -u root -p club_management < .\DATABASE\club_management.sql
```

The SQL file creates the required tables and inserts default sample data for:

- admin
- clubs
- club chats
- notifications
- enrollments
- club member data
- event-related records

---

## Running the Project

### Option A: Run with PHP built-in server

Open a terminal and run:

```bash
cd "C:\Users\sheel\Downloads\club_management_system (1)\club_management_system"
php -S localhost:8000
```

Then visit:

```text
http://localhost:8000/frontend/index.html
```

### Option B: Run through XAMPP / WAMP

1. Copy the project into the web root.
2. Start Apache and MySQL.
3. Open the app in the browser.

Example for XAMPP:

```text
C:\xampp\htdocs\club_management_system
```

Then access:

```text
http://localhost/club_management_system/frontend/index.html
```

---

## Default Admin Account

The SQL file includes a default admin entry:

- Username: `admin`
- Password: `admin123`

This is intended for demo/testing purposes.

---

## Main User Flow

### Student Flow

1. Student opens `frontend/student_login.html`
2. Enters username and password
3. `backend/login.php` validates the data against the `performer` table
4. If successful, user is redirected to the `student_dashboard.html`
5. User can enroll in clubs or view events

### Club Member Flow

1. Club member opens `frontend/club_login.html`
2. Enters club member username and password
3. PHP checks the `coach` table and confirms approval status
4. User is redirected to the club dashboard
5. Member can request or submit events for admin approval

### Admin Flow

1. Admin opens `frontend/admin_login.html`
2. Admin credentials are validated against the `admin` table
3. Admin is redirected to the admin dashboard
4. Admin reviews events and notifications, then approves or rejects them

---

## Important Backend Files

These files are central to the application logic:

- `backend/config.php` — database connection setup
- `backend/login.php` — login verification for all roles
- `backend/student_signup.php` — student registration logic
- `backend/club_signup.php` — club member registration logic
- `backend/approve_event.php` — admin event approval
- `backend/fetch_notifications.php` — retrieves active notifications
- `backend/send_notification.php` — creates notifications
- `backend/chat_send.php` — sends messages to chat tables
- `backend/chat_fetch.php` — retrieves chat messages
- `backend/enroll_club.php` — student club enrollment logic
- `backend/graph_data.php` — data used for graphs and dashboards

---

## How the App Stores Data

The database contains multiple tables, including:

- `admin` — admin credentials
- `clubs` — club definitions
- `coach` — club member data
- `performer` — student data
- `enrollments` — student-to-club membership records
- `notifications` — notification messages
- `chat_messages` and `club_chats` — message records
- `events` or related resource tables — event submission data

Not all tables may be visible in the SQL dump snippet, but the project structure clearly indicates an event and club management model.

---

## Common Use Cases

This application can be used for:

- campus club registration
- event planning and approval
- club communication and announcements
- tracking enrolled students
- admin monitoring of club activities

---

## Troubleshooting Guide

### 1. Connection error to MySQL

Symptoms:

- page loads but database actions fail
- login does not work
- system shows database errors

Fix:

- verify MySQL is running
- check the username/password in `backend/config.php`
- make sure the database exists

### 2. Login not working

Possible causes:

- wrong database imported
- wrong password in MySQL
- user does not exist in table
- admin or member approval status is missing

Check the corresponding table and confirm the credentials match exactly.

### 3. Pages do not load properly

Possible causes:

- opening HTML files directly from the filesystem instead of from a server
- PHP not installed correctly
- Apache not running

Use a local web server and access pages via localhost.

### 4. PHP command is not recognized

Run:

```bash
php -v
```

If it fails, install PHP and add it to the PATH.

### 5. MySQL client command is not recognized

Run:

```bash
mysql --version
```

If it fails, install or configure MySQL properly.

---

## Security Considerations

This project is educational and does not implement advanced production security practices. Some missing protections include:

- password hashing for all roles
- prepared statements for all SQL queries
- CSRF token validation
- role-based page restrictions
- secure cookie/session settings
- HTTPS support

For production deployment, these protections should be added before public usage.

---

## Developer Notes

This project is a good example of a small PHP CRUD-style application. It demonstrates:

- role-based access patterns
- server-side form handling
- database-driven data processing
- dashboard and chat-style UI implementation

If you are customizing the project, recommended improvements include:

- sanitize and validate inputs
- hash passwords with `password_hash()`
- use prepared statements everywhere
- centralize repetitive SQL logic
- improve session handling and admin protection
- refactor large files into modular components

---

## License

This project is intended for educational and demonstration purposes only.

---

## Summary

The Club Management System is a role-based campus club application that helps students, club members, and admins manage events, memberships, notifications, and communication in one place. It is easy to run locally using PHP and MySQL and is a practical project for learning how PHP applications interact with a database.

This README provides the basics for setup, configuration, and local execution. If needed, the next step can be to add a more advanced deployment guide or improve the app for production readiness.
