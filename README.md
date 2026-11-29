# 🎓 AI Skill Gap Analyzer

An intelligent web-based application designed to help students identify skill gaps between their current technical skills and their desired career goals. The application helps students understand which skills they already have and which skills they need to improve to become career-ready.

🌐 **Live Application:** https://ai-skill-gap-analyzer-t0ib.onrender.com

📂 **GitHub Repository:** https://github.com/TheAditiCode/AI-Skill-Gap-Analyzer

---

## 📌 Project Description

The **AI Skill Gap Analyzer** is a Java-based web application that allows students to register, manage their technical skills, select career goals, and analyze the skills required for their desired careers.

The system compares students' existing skills with the skills required for a selected career and identifies missing skills that students should focus on improving.

The main objective is to help students understand their current skill level and plan their technical learning journey.

## 🎯 Objectives

- Help students identify their existing technical skills.
- Analyze the gap between current skills and career requirements.
- Identify missing skills for selected career paths.
- Help students focus on improving relevant technical skills.
- Provide a simple and user-friendly student dashboard.

## 🛠️ Technologies and Tools Used

| Category | Technologies |
|---|---|
| Programming Language | Java |
| Frontend | HTML, CSS, JavaScript |
| Backend | Java Servlets, JSP |
| Database Connectivity | JDBC |
| Database | MySQL, TiDB Cloud |
| ORM | Hibernate |
| Server | Apache Tomcat 9 |
| IDE | NetBeans 28 |
| Build Tool | Maven |
| Local Database Tool | XAMPP, phpMyAdmin |
| Version Control | Git and GitHub |
| Deployment | Render |

## ✨ Features and Functionalities

### 1. Student Registration
- New students can create an account.
- Student information is stored in the database.
- Email is used for account identification.

### 2. Student Login
- Registered students can log in.
- Session management maintains the student's login state.

### 3. Student Dashboard
- Displays student-related information.
- Provides navigation to different application modules.

### 4. Skill Management
- Students can manage their technical skills.
- Supports adding, updating, and deleting skills.

### 5. Career Selection
- Students can select their desired career goal.
- Career requirements are stored in the database.

### 6. Skill Gap Analysis
- Compares existing student skills with career-required skills.
- Identifies matched skills.
- Displays missing skills that need improvement.

### 7. Profile Management
- Students can view and manage their profile information.

### 8. Student Data Synchronization
- The optional `StudentSync.java` program copies student records from TiDB Cloud to a local XAMPP database.
- Synchronization runs periodically while the Java program and local MySQL server are running.

## 🗄️ Database Design

The application uses the following database tables:

| Table | Purpose |
|---|---|
| `students` | Stores student registration and account details |
| `student_skills` | Stores skills associated with students |
| `skills` | Stores available technical skills |
| `careers` | Stores career information |
| `career_skills` | Stores skills required for different careers |

**Database Name:** `ai_skill_gap_analyzer`

The application supports MySQL-compatible database connectivity using JDBC.

## 💻 Installation and Execution Instructions

### Prerequisites

Install the following software:

1. Java Development Kit (JDK 8 or compatible configuration)
2. NetBeans IDE 28
3. Apache Tomcat 9
4. XAMPP
5. Git

### Step 1: Clone the Repository

Open a terminal and execute:

```bash
git clone https://github.com/TheAditiCode/AI-Skill-Gap-Analyzer.git
```

### Step 2: Open the Project

1. Open NetBeans IDE.
2. Select **File → Open Project**.
3. Choose the downloaded project folder.
4. Wait for Maven dependencies to load.

### Step 3: Configure the Database

For local development:

1. Open XAMPP Control Panel.
2. Start Apache and MySQL.
3. Open phpMyAdmin.
4. Create a database named:

```sql
CREATE DATABASE ai_skill_gap_analyzer;
```

5. Import or execute the project's database schema SQL file, if included in the repository.

Make sure the required tables and relationships are created.

### Step 4: Configure Database Connectivity

The application uses environment variables for remote database configuration.

For TiDB Cloud deployment, configure:

```text
DB_TYPE=tidb
DB_URL=your_database_jdbc_url
DB_USERNAME=your_database_username
DB_PASSWORD=your_database_password
```

For local XAMPP development, configure the local MySQL connection in the database connection utility.

**Important:** Never upload actual database passwords, private credentials, or truststore passwords to GitHub.

### Step 5: Run the Application

1. Open the project in NetBeans.
2. Configure Apache Tomcat 9 as the server.
3. Right-click the project.
4. Select **Clean and Build**.
5. Select **Run**.
6. Open the application in your browser.

Local application address:

```text
http://localhost:8080/AiSkillGapAnalyzerWeb/
```

The context path may differ depending on the project configuration.

## ☁️ Deployment

The application is deployed using **Render**.

- Hosting Platform: Render
- Application Backend: Java Web Application
- Database: TiDB Cloud
- Database Connectivity: JDBC
- Repository: GitHub

### Live Application URL

https://ai-skill-gap-analyzer-t0ib.onrender.com

The deployed application can be accessed through the live URL. Database credentials are configured through environment variables rather than being stored in the source code.

## 📸 Application Screenshots
### 1. Home Page
![Home Page](screenshots/home.png)

### 2. Student Registration
![Student Registration](screenshots/register.png)

### 3. Student Login
![Student Login](screenshots/login.png)

### 4. Student Dashboard
![Student Dashboard](screenshots/dashboard.png)

### 5. Manage Skills
![Manage Skills](screenshots/manage-skills.png)

### 6. Skill Gap Analysis
![Skill Gap Analysis](screenshots/skill-gap.png)

### 7. Student Profile
![Student Profile](screenshots/profile.png)

## 🔐 Security

- Database credentials are configured using environment variables.
- Student passwords should be stored as password hashes.
- Database operations use JDBC prepared statements.
- Student sessions are managed through the application.

## 🚀 Future Enhancements

- Personalized learning recommendations.
- Integration with online learning platforms.
- More career paths and technical skills.
- Progress tracking for missing skills.
- Improved analytics and reporting.

## 👩‍💻 Developer

**Project:** AI Skill Gap Analyzer

**Developer:** Aditi Singh,Shivani Raj

**Course:** B.Tech – Computer Science and Engineering

**University:** Marwadi University

**GitHub:** https://github.com/TheAditiCode

---

## 📄 Conclusion

The AI Skill Gap Analyzer provides a platform for students to evaluate their existing technical skills and understand the skills required for their desired career paths.

This project demonstrates the practical implementation of Java web technologies, database connectivity, and web application deployment.

**Thank you for visiting the AI Skill Gap Analyzer project!**
