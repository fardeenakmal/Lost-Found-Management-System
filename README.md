# 🎒 Lost & Found Management System

<p align="center">

![Java](https://img.shields.io/badge/Java-17+-orange?style=for-the-badge&logo=openjdk)
![JSP](https://img.shields.io/badge/JSP-Servlet-blue?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql)
![JDBC](https://img.shields.io/badge/JDBC-Database-green?style=for-the-badge)
![Tomcat](https://img.shields.io/badge/Apache-Tomcat-yellow?style=for-the-badge&logo=apachetomcat)
![License](https://img.shields.io/badge/License-MIT-success?style=for-the-badge)

</p>

---

## 📖 Overview

The **Lost & Found Management System** is a Java Web Application developed using **JSP, Servlets, JDBC, and MySQL**. It provides a centralized platform where users can report lost or found items, search existing records, and claim recovered belongings.

This project eliminates manual record-keeping and improves the efficiency of managing lost and found items in colleges, offices, organizations, and public places.

---

# ✨ Features

### 👤 User Authentication
- User Registration
- Secure Login
- Logout

### 📦 Item Management
- Report Lost Items
- Report Found Items
- View All Reports
- Delete Reports
- Claim Found Items

### 🔍 Search System
- Search by Item Name
- Search by Category
- Search by Description

### 📊 Dashboard
- User-friendly Dashboard
- Easy Navigation
- Responsive Interface

---

# 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Java | Backend |
| JSP | Frontend |
| Servlets | Business Logic |
| JDBC | Database Connectivity |
| MySQL | Database |
| Apache Tomcat | Web Server |
| HTML5 | Structure |
| CSS3 | Styling |
| Eclipse IDE | Development |

---

# 📂 Project Structure

```
LostFoundManagementSystem
│
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── lostfound
│       │           ├── dao
│       │           ├── model
│       │           ├── servlet
│       │           └── util
│       │
│       └── webapp
│           ├── css
│           ├── includes
│           ├── assets
│           ├── js
│           ├── login.jsp
│           ├── register.jsp
│           ├── dashboard.jsp
│           ├── reportLost.jsp
│           ├── reportFound.jsp
│           ├── search.jsp
│           └── viewReports.jsp
│
└── README.md
```

---

# 🗄️ Database

Database Name

```sql
lost_found_db
```

Main Tables

- users
- items

---

# ⚙️ Installation

## 1. Clone Repository

```bash
git clone https://github.com/fardeenakmal/LostFoundManagementSystem.git
```

---

## 2. Import Project

- Open Eclipse IDE
- Import Existing Project
- Configure Apache Tomcat

---

## 3. Create Database

Create a MySQL database.

```sql
CREATE DATABASE lost_found_db;
```

Import the SQL file provided in the project.

---

## 4. Configure Database Connection

Open

```
DBConnection.java
```

Update:

```java
private static final String URL = "jdbc:mysql://localhost:3306/lost_found_db";
private static final String USER = "root";
private static final String PASSWORD = "your_password";
```

---

## 5. Add MySQL Connector

Add

```
mysql-connector-j-8.x.x.jar
```

to the project's libraries if not already added.

---

## 6. Run Project

Start Apache Tomcat and open:

```
http://localhost:8080/LostFoundManagementSystem/
```

---
# 📸 Screenshots

## 🔑 Login Page

![Login Page](src/main/screenshots/login.png)

---

## 📝 Registration Page

![Registration Page](src/main/screenshots/register.png)

---

## 📊 Dashboard

![Dashboard](src/main/screenshots/dashboard.png)

---

## 🎒 Report Lost Item

![Report Lost Item](src/main/screenshots/report-lost.png)

---

## 📦 Report Found Item

![Report Found Item](src/main/screenshots/report-found.png)

---

## 🔍 Search Items

![Search Items](src/main/screenshots/search.png)

---

## 📋 View Reports

![View Reports](src/main/screenshots/reports.png)

---
# 🔄 Workflow

```
User
   │
   ▼
Register/Login
   │
   ▼
Dashboard
   │
   ├───────────────┐
   ▼               ▼
Report Lost    Report Found
   │               │
   └───────┬───────┘
           ▼
      MySQL Database
           │
           ▼
Search Reports
           │
           ▼
Claim Item
```

---

# 🚀 Future Enhancements

- Email Notifications
- Admin Dashboard
- Image Upload
- QR Code Support
- Google Maps Integration
- Mobile Responsive UI
- Role-Based Authentication
- Password Encryption
- Report Export (PDF/Excel)

---

# 🎯 Learning Outcomes

This project demonstrates practical implementation of:

- Java Servlets
- JSP
- MVC Architecture
- JDBC
- CRUD Operations
- Session Management
- MySQL Database Design
- Form Validation
- Responsive UI Design

---

# 👨‍💻 Author

**Fardeen Akmal**

Computer Science Engineering (IoT, Cyber Security & Blockchain)

LinkedIn:
> https://www.linkedin.com/in/fardeenakmal

GitHub:
> https://github.com/fardeenakmal

---

# ⭐ Support

If you found this project useful, consider giving it a ⭐ on GitHub!

---

# 📜 License

This project is developed for educational purposes and is open-source under the **MIT License**.
