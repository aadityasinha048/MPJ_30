# 👥 Employee Registration System

A full-stack **Java Web Application** built with JSP, Servlet, JDBC, and MySQL — featuring a clean, modern UI with CRUD (Create, Read, Update, Delete) operations for employee management.

---

## 🛠️ Tech Stack

| Layer       | Technology                        |
|-------------|-----------------------------------|
| Frontend    | HTML5, CSS3, JSP (JSTL)           |
| Backend     | Java Servlet (MVC pattern)        |
| Database    | MySQL 8.x                         |
| Build Tool  | Apache Maven 3.x                  |
| Server      | Apache Tomcat 7 (embedded via plugin) |
| Connector   | MySQL Connector/J 8.0.13          |

---

## ✨ Features

- 📋 **Register** new employees with full details
- 🔍 **View** all employees in a sortable table
- ✏️ **Edit** employee information
- 🗑️ **Delete** employees with confirmation
- 🎨 **Responsive UI** — works on desktop and mobile
- 🚀 **Animated landing page** with glassmorphism design
- 🏷️ **Department badges**, avatar initials, and salary highlighting

---

## 📁 Project Structure

```
employee-registration/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/employee/
│       │       ├── model/
│       │       │   └── Employee.java          # Entity POJO
│       │       ├── dao/
│       │       │   └── EmployeeDAO.java       # JDBC Data Access Object
│       │       └── servlet/
│       │           └── EmployeeServlet.java   # Controller (MVC)
│       └── webapp/
│           ├── css/
│           │   └── style.css                  # Enhanced stylesheet
│           ├── WEB-INF/
│           │   └── web.xml                    # Servlet config
│           ├── index.jsp                      # Landing page
│           ├── employee-form.jsp              # Add / Edit form
│           └── employee-list.jsp              # Employee table
├── sql/
│   └── schema.sql                             # DB setup script
└── pom.xml                                    # Maven config
```

---

## ⚙️ Prerequisites

Make sure you have the following installed:

- Java JDK 8 or higher → [Download](https://adoptium.net/)
- Apache Maven 3.6+ → [Download](https://maven.apache.org/download.cgi)
- MySQL 8.x → [Download](https://dev.mysql.com/downloads/)

Verify installations:
```bash
java -version
mvn -version
mysql --version
```

---

## 🚀 Running Locally

### Step 1 — Set up the Database

Open MySQL CLI or MySQL Workbench and run:

```bash
mysql -u root -p < sql/schema.sql
```

Or manually:

```sql
CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

CREATE TABLE IF NOT EXISTS employee (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(15),
    department  VARCHAR(50),
    designation VARCHAR(50),
    salary      DECIMAL(10,2),
    date_joined DATE,
    address     VARCHAR(255),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Step 2 — Configure Database Credentials

Open `src/main/java/com/employee/dao/EmployeeDAO.java` and update:

```java
private static final String JDBC_URL      = "jdbc:mysql://localhost:3306/employee_db?useSSL=false&allowPublicKeyRetrieval=true";
private static final String JDBC_USERNAME = "root";         // ← your MySQL username
private static final String JDBC_PASSWORD = "your_password"; // ← your MySQL password
```

### Step 3 — Build & Run

```bash
# Clone / navigate to the project directory
cd employee-registration

# Build the project
mvn clean package

# Run with embedded Tomcat on port 8080
mvn tomcat7:run
```

### Step 4 — Open in Browser

```
http://localhost:8080/employee-registration
```

---

## 🌐 URL Mapping

| URL                                       | Action                  |
|-------------------------------------------|-------------------------|
| `GET  /`                                  | Redirect to landing page |
| `GET  /list`                              | View all employees      |
| `GET  /new`                               | Show registration form  |
| `POST /insert`                            | Register new employee   |
| `GET  /edit?id={id}`                      | Show edit form          |
| `POST /update`                            | Update employee         |
| `GET  /delete?id={id}`                    | Delete employee         |

---

## 🎨 UI Highlights

- **Landing page** — glassmorphism card with animated gradient background, floating icon, and feature highlights
- **Navbar** — sticky, frosted-glass navigation with active state indicators
- **Form page** — gradient header, two-column layout, smooth focus states
- **Employee list** — gradient table header, avatar initials, department badges, hover effects
- **Buttons** — gradient primary with lift animation, outlined variants
- **Responsive** — fully adaptive from mobile (375px) to wide desktop

---

## 📦 Build Commands

```bash
mvn clean          # Clean target directory
mvn compile        # Compile Java sources
mvn package        # Build WAR file
mvn tomcat7:run    # Start embedded Tomcat at localhost:8080
```

---

## 📝 Notes

- The app uses **Tomcat's embedded Maven plugin** — no need to install Tomcat separately for local development.
- To deploy to an external Tomcat, copy the WAR from `target/employee-registration.war` to the Tomcat `webapps/` directory.
- Passwords are stored as-is in this demo. For production, add password hashing (BCrypt).
- JDBC connection pooling (c3p0 or HikariCP) is recommended before going to production.

---

## 📄 License

MIT — free to use and modify.
