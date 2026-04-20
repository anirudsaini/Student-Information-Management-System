# Student Information Management System (SIMS)

<p align="center">
  <img src="image/ER%20Mapping.png" alt="Relational Schema" width="75%"/>
</p>

## 👨‍💻 Developed By

| Field | Details |
|-------|---------|
| **Name** | Anirudh Saini |
| **College** | Shobhi University, Gangoh |
| **Project** | Mini Project — Student Information Management System |

---

## 📋 Overview

Student Information Management System (SIMS) is a fully computerized web-based system where all student-related data can be stored, retrieved, monitored and analysed. Data is saved at a centralized location with role-based login access for both Teachers and Students.

The system helps manage admission records, attendance tracking, exam & internal marks, notice board announcements, subject info, and teacher information.

---

## 🛠️ Technology Stack

| Technology | Usage |
|-----------|-------|
| **PHP** | Server-side scripting, session management, database operations |
| **MySQL / MariaDB** | Database (via XAMPP) |
| **HTML / CSS** | Frontend structure and Classic Blue academic UI |
| **Bootstrap 4** | Responsive layout and components |
| **JavaScript** | Interactive elements, charts |
| **Font Awesome** | Icons |

---

## 👥 Roles & Features

### 👨‍🏫 Teacher Portal
- Register & Login as Teacher
- Admit new students, update & delete student details
- View all students list with search
- Add, edit, delete Subject details with instructor info
- Create and broadcast announcements to all students
- Update attendance for each student
- Update Internal Assessment marks (IA1, IA2, IA3)
- Update Final Exam marks

### 👨‍🎓 Student Portal
- Register & Login using Student ID
- View personal profile (Basic, Personal, Parent details)
- View announcements from subject teachers
- View subject details and teacher contact info
- View Internal Assessment results per subject
- View Final Exam results with totals
- View attendance percentage with chart

---

## ⚙️ Setup Instructions

### Requirements
- [XAMPP](https://www.apachefriends.org/index.html) (Apache + MySQL)
- Any modern browser

### Steps

**1. Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/SIMS.git
```

**2. Move project to XAMPP**
```
Copy the SIMS_fixed folder to:
C:\xampp\htdocs\SIMS_fixed
```

**3. Setup Database**
- Start XAMPP — start both **Apache** and **MySQL**
- Open browser: `http://localhost/phpmyadmin`
- Create new database: `student_details_mini_project_`
- Click **Import** tab → Choose file → select `resource/student_details_mini_project_.sql`
- Click **Go**

**4. Configure Database Connection**
```bash
# Rename config.example.php to config.php
# Edit config.php with your credentials:
```
```php
<?php
$conn = mysqli_connect("localhost", "root", "", "student_details_mini_project_");
?>
```
> Default XAMPP password is blank — leave password field empty

**5. Open in Browser**
```
http://localhost/SIMS_fixed/
```

**6. Register & Login**
- Go to Teacher Portal → Sign Up → create your teacher account
- Go to Student Portal → Sign Up (Student ID must exist in DB first via Teacher)

---

## 📁 Project Structure

```
SIMS_fixed/
├── index.php                  # Landing / Welcome page
├── config.php                 # DB connection (not on GitHub)
├── config.example.php         # Template for config.php
├── function.php               # Helper functions
├── Teacher Login/
│   ├── HomePage.php           # Teacher dashboard
│   ├── login.php / register.php / logout.php
│   ├── Students/              # Admit, Update, View, Delete students
│   └── Academics/             # Subjects, Attendance, Internals, Exam, Announcements
├── Student Login/
│   ├── HomePage.php           # Student dashboard
│   ├── login.php / register.php / logout.php
│   └── Academics/             # View marks, attendance, subjects, announcements
├── css/
│   ├── styles.css             # SB Admin base styles
│   └── sims_theme.css         # Classic Blue academic theme (custom)
├── js/                        # Scripts
├── image/                     # Project images
└── resource/
    └── student_details_mini_project_.sql   # Database schema (fresh, no data)
```

---

## 📝 Notes

- `config.php` is excluded from GitHub via `.gitignore` to protect database credentials
- SQL file contains **only table structure and triggers** — no default/dummy data
- Triggers are MariaDB-compatible (merged into single trigger per table to avoid version conflicts)
- UI uses a Classic Blue academic theme built on top of SB Admin 2 + Bootstrap 4

---

## 📜 License
This project is for educational purposes — Mini Project submission at Shobhi University, Gangoh.
